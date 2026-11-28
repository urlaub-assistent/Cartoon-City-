extends Node
## Small, reusable money system. No purchases are active in the meadow test yet.

signal balance_changed(new_balance: int)

var balance: int = 0


func add_money(amount: int) -> void:
	if amount <= 0:
		return
	balance += amount
	balance_changed.emit(balance)


func can_afford(cost: int) -> bool:
	return cost >= 0 and balance >= cost


func spend_money(cost: int) -> bool:
	if cost < 0 or balance < cost:
		return false
	balance -= cost
	balance_changed.emit(balance)
	return true


func get_save_data() -> Dictionary:
	return {"balance": balance}


func load_save_data(data: Dictionary) -> void:
	balance = maxi(0, int(data.get("balance", 0)))
	balance_changed.emit(balance)
