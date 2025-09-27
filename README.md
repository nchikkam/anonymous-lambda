# anonymous-lambda

## basic
input:
```
\x.\y.(x y)
((λx.λy.(x y)) z)
(λx.(x x)) (λx.(x x))
```

output:
```
λx.λy.(x y)
(λx.(x x)) (λx.(x x))
```

Note: 
- the third input will never terminate as it is Ω combinator — it reduces infinitely.