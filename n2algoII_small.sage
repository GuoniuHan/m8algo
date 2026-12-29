var('x')
d=3
NM=['c','baruk','barvk','u%dk'%(d),'v%dk'%(d),'u%dk'%(d),'v%dk'%(d)]
for s in range(7):
  h=d if s>=5 else 0
  exec("S%s=[var('%s'+str(%d+i)) for i in range(d+1)]"%('cuvUVXY'[s],NM[s],h))

def cf(f,m): return expand(f.normalize()).coefficient(x,m)
def S(m):
  if m==0: return 1
  if m==1: return 1+SU[d-1]*x
  return (1+SU[d-m]*x)*S(m-1) - SV[d-m]*x^2*S(m-2)

H=1+Su[2]*x^d+SY[0]*x^2*S(d-2)
G=1+sum([Sc[j]* x^j for j in range(1,d)])
print("d=", d, ";  P(x)=", G)
print(SY[0],"=", Sv[1]/(prod([SV[j] for j in range(1,d)])))
for j in range(d-1):
  if d-j==2:
    print(SX[d], "=", factor(cf(G,1)))
    G=1+SX[d]*x
  print(SX[j+1], '=', cf(H,1)-cf(G,1))
  print(SY[j+1], '=', cf(G,2)+SX[j+1]*cf(G,1) - cf(H,2))
  FF=expand((1+ SX[j+1]*x)*G-H).list(x)[3:]
  H, G=G, 1+sum([FF[z]*x^(z+1)  for z in range(len(FF))])/SY[j+1]
