var('x')
d=3
SM="uabABXY"
for z in SM: exec("V%s=[var('%s'+str(i)) for i in range(d+1)]"%(z,z))

def S(m):
  if m==0: return 1
  if m==1: return x+VA[d-1]
  return (x+VA[d-m])*S(m-1) + VB[d-m+1]*S(m-2)

def cf(f,m): return expand(f).coefficient(x,m)

H=x^d+Va[2]-VY[1]*S(d-2)
G=x^(d-1)+sum([Vu[j]* x^(d-1-j) for j in range(1,d)]) # = P^*(x)
print("d=", d, ";  P*(x)=", G)
print(VY[1],"=",(-1)^(d+1)*Vb[2]/(prod([VB[j] for j in range(2,d+1)])))
for j in range(d-1):  # m=d-j,  d-m=j
  m=d-j
  if m==2:
    print(VX[d], "=", cf(G,0))
    G=x+VX[d]
  print(VX[j+1], '=', cf(H,m-1)-cf(G,m-2))
  print(VY[j+2], '=', cf(H,m-2)-cf(G,m-3)-VX[j+1]*cf(G,m-2))
  FF=expand(H-(x+ VX[j+1])*G).list(x)[:m-2]
  H=G
  G=sum([FF[z]*x^z  for z in range(len(FF))])/VY[j+2] + x^(m-2)
