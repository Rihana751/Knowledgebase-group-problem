# Predicate Calculus Representation  

## 1. Predicates

Predicate	Meaning
\(Perishable(x)\)	Item \(x\) is perishable.
\(ShelfLife(x,d)\)	Item \(x\) has a shelf life of \(d\) days.
\(CurrentStock(x,s)\)	Current stock of item \(x\) is \(s\) units.
\(MinStock(x,m)\)	Minimum stock limit for item \(x\) is \(m\) units.
\(DaysOnShelf(x,d)\)	Item \(x\) has been on the shelf for \(d\) days.
\(DeliveryDay(x,t)\)	Item \(x\) is delivered according to schedule \(t\).
\(NeedsRestock(x)\)	Item \(x\) needs restocking.
\(ReorderQuantity(x,q)\)	The order quantity for item \(x\) is \(q\).
\(CanRestockToday(x,t)\)	Item \(x\) can be restocked on day \(t\).
\(ExpiryWarning(x)\)	Item \(x\) is expired or has one day or less remaining.
\(UrgentAttention(x)\)	Item \(x\) needs restocking and has an expiry warning.


Variables: \(x\) = item; \(s\) = current stock; \(m\) = minimum stock; \(d\) = number of days; \(t\) = day or delivery schedule; \(q\) = reorder quantity.

## 2. Predicate-calculus rules

### Rule 1: Restocking requirement

An item needs restocking when its current stock is below its minimum stock limit.
\[
\forall x,s,m\;
[(CurrentStock(x,s)\land MinStock(x,m)\land s<m)
\rightarrow NeedsRestock(x)]
\]

### Rule 2: Reorder quantity

The target stock is three times the minimum stock limit. The order quantity is the target stock minus the current stock.
\[
\forall x,s,m,q\;
\begin{aligned}
[&NeedsRestock(x)\land CurrentStock(x,s)\\
&\land MinStock(x,m)\land q=3m-s]\\
&\rightarrow ReorderQuantity(x,q)
\end{aligned}
\]

### Rule 3: Delivery availability

An item can be restocked on day \(t\) if it needs restocking and its delivery schedule is daily or matches day \(t\).
\[
\forall x,t\;
\begin{aligned}
[&NeedsRestock(x)\land\\
&(DeliveryDay(x,daily)\lor DeliveryDay(x,t))]\\
&\rightarrow CanRestockToday(x,t)
\end{aligned}
\]

### Rule 4: Expiry warning

A perishable item receives an expiry warning when its remaining shelf life is one day or less.
\[
\forall x,m,d\;
\begin{aligned}
[&Perishable(x)\land ShelfLife(x,m)\\
&\land DaysOnShelf(x,d)\land m-d\leq1]\\
&\rightarrow ExpiryWarning(x)
\end{aligned}
\]

### Rule 5: Urgent attention

An item requires urgent attention when it both needs restocking and has an expiry warning.
\[
\forall x\;
[(NeedsRestock(x)\land ExpiryWarning(x))
\rightarrow UrgentAttention(x)]
\]

## 3. Logical symbols

Symbol	Meaning
\(\forall\)	For all
\(\land\)	AND
\(\lor\)	OR
\(\rightarrow\)	Implies
\(<\)	Less than
\(\leq\)	Less than or equal to
\(=\)	Equal to


## 4. Summary

The predicate-calculus rules express the conditions used by the inventory system to determine restocking needs, calculate order quantities, check supplier delivery availability, identify expiry warnings and flag items requiring urgent attention. The rules are applied to the item-specific facts stored separately in the project's knowledge base.