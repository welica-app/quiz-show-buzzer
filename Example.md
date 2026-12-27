# An example: the bell of a lift

This is another block, so that you can see how the pieces look. A bell rings when a lift is not safe.

**The rules.** The bell rings if the door is open while the lift moves. It also rings if the door is open while the lift is too heavy. In all other cases it is quiet.

## Signs that join two inputs

- `a && b` means: a and b are both 1.
- `a || b` means: a is 1, or b is 1, or both.
- `!a` means: a is 0.

Put brackets around each pair, so that it is clear what belongs together.

## The block

```
always @(posedge clk) begin
  if (reset)
    bell <= 0;
  else if ((door_open && moves) || (door_open && too_heavy))
    bell <= 1;
  else
    bell <= 0;
end
```

It is read from top to bottom at each tick. In a chain of `if` and `else if`, only the first one that is true is carried out. `<=` gives a lamp or a bell its new value at this tick. If no line gives a new value, the old one stays.

`begin` and `end` hold several lines together, like brackets.

## Its test

```
//  reset  door moves heavy   expected bell
tick(1,    0,0,0,             0);
tick(0,    1,1,0,             1);
tick(0,    0,1,0,             0);
```

The second line says: reset is off, the door is open, the lift moves, and it is not too heavy. The first rule says that the bell must ring, so the last number is 1. That number comes from the rules. Nobody has looked at the block to find it.

## Reading a result

```
tick  reset  door moves heavy  expected  got
   1    1       0 0 0             0       0   ok
   2    0       1 1 0             1       0   WRONG
   3    0       0 1 0             0       1   WRONG
```

This is the same test on a faulty lift block. Look at the first wrong tick before all others. A later one is often only a result of the first.
