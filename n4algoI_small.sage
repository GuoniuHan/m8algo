# Algorithm I, by contraction only.

var('x')
d=3
for z in "cuv": exec("S%s=[var('%s'+str(i)) for i in range(2*d+2)]"%(z,z))
Sa =[0, Sv[0]]+[-j*x^2 for j in Sv[1:]]
Sb =[1+j*x for j in Su]
baru2=var('baru2')
barb2=1+baru2*x^d
barv1=var('barv1')
bara2=-barv1*x^(2*d)

def Va(eq): return([j for j in eq.variables() if j not in Sc and j!= baru2])

def var_val(v):
  for j in range(len(Su)):
    if v==Su[j]: return(2*j)
  for j in range(len(Sv)):
    if v==Sv[j]: return(2*j+1)

def B(Sa,Sb,m,k):
  if m==-1: return 0
  if m==0: return 1
  return expand((Sb[m+k]*B(Sa,Sb,m-1,k) + Sa[m+k]*B(Sa,Sb,m-2,k)))

Px=1+sum([Sc[j]* x^j for j in range(1,d)])
dif0=bara2 - (-1)^(d-1) *prod([Sa[j]  for j in range(2, d+2)  ])
dif1=B(Sa,Sb, d-1,d+1) -  Px
dif2=B(Sa,Sb, d,d)  + Sa[d+1] * B(Sa,Sb, d-2,1)-barb2
print("d=",d, "  P(x)=", Px)
EQS=[]
for df in [dif0, dif1, dif2]:
  for cf in expand(df).list(x): EQS.append(cf)
EQS=[eq for eq in EQS if eq!=0]
EQS=[eq.normalize() for eq in EQS]
for eq in EQS: print(eq, " = 0")

for lp in range(2*d+2):
  if len(EQS)==0: break
  v=[len(Va(eq)) for eq in EQS]
  j=v.index(min(v))
  eq=EQS[j]
  del EQS[j]
  V=Va(eq)
  h=[var_val(j) for j in V]
  R=solve(eq, V[h.index(max(h))])[0]
  print(R.lhs(), "=", R.rhs())
  EQS=[eq.subs(R).normalize() for eq in EQS]
