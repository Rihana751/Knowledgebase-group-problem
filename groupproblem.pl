
% 1. FACTS ABOUT THE SHOP

% --- Item Categories ---
perishable(milk).
perishable(bread).
perishable(eggs).
non_perishable(sugar).
non_perishable(cooking_oil).
non_perishable(maize_flour).
non_perishable(soda).

% --- Shelf Life (in days) ---
shelf_life(milk, 3).
shelf_life(bread, 4).
shelf_life(sugar, 180).
shelf_life(cooking_oil, 180).
shelf_life(maize_flour, 180).
shelf_life(soda,200).
shelf_life(eggs,21).

% --- Current Stock on Shelf (units) ---
current_stock(milk, 4).
current_stock(bread, 2).
current_stock(sugar, 15).
current_stock(cooking_oil, 3).
current_stock(maize_flour, 10).
current_stock(soda,50).
current_stock(eggs,20).

% --- Minimum Stock Limit Before Restock ---
min_stock(milk, 5).
min_stock(bread, 4).
min_stock(sugar, 5).
min_stock(cooking_oil, 5).
min_stock(maize_flour, 5).
min_stock(soda,10).
min_stock(eggs,13).


% --- Days in Stock (How long current batch has been on the shelf) ---
days_on_shelf(milk, 2).
days_on_shelf(bread, 4).
days_on_shelf(sugar, 20).
days_on_shelf(cooking_oil, 15).
days_on_shelf(maize_flour, 10).
days_on_shelf(soda,17).
days_on_shelf(eggs,5).

% --- Supplier Delivery Schedule ---
delivery_day(milk, daily).
delivery_day(bread, daily).
delivery_day(sugar, saturday).
delivery_day(cooking_oil, saturday).
delivery_day(maize_flour, saturday).
delivery_day(soda,saturday).
delivery_day(eggs,saturday).


% 2. RULES TO HELP THE SHOPKEEPER

% Rule 1: Check if an item needs restocking (current stock is below minimum)
needs_restock(Item) :-
    current_stock(Item, Stock),
    min_stock(Item, Limit),
    Stock < Limit.

% Rule 2: Calculate exact number of units to order 
reorder_quantity(Item, OrderQty) :-
    needs_restock(Item),
    current_stock(Item, Stock),
    min_stock(Item, Limit),
    TargetStock is Limit * 3,
    OrderQty is TargetStock - Stock.

% Rule 3: Check if an item can be restocked on a given day
can_restock_today(Item, Today) :-
    needs_restock(Item),
    (delivery_day(Item, daily) ; delivery_day(Item, Today)).

% Rule 4: Flag perishable items that are expired or expiring within 1 day
expiry_warning(Item) :-
    perishable(Item),
    shelf_life(Item, MaxDays),
    days_on_shelf(Item, CurrentDays),
    RemainingDays is MaxDays - CurrentDays,
    RemainingDays =< 1.

% Rule 5: Show alert (if the item is both low in stock and expiring soon)
urgent_attention(Item) :-
    needs_restock(Item),
    expiry_warning(Item).