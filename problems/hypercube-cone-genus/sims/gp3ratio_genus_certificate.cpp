// All-order certificate for orientable genus and cone genus of GP(3m,m), m>=2.
// Compile: g++ -std=c++17 -O3 gp3ratio_genus_certificate.cpp -o cert
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <map>
#include <vector>
using namespace std;
constexpr int W=3,L=2*W,MS=1<<L,NEG=-100000;
using P=array<int,L>;
struct State{P p;int m;};
uint32_t key(P p){uint32_t k=0;for(int i=0;i<L;i++)k|=uint32_t(p[i])<<(3*i);return k;}
struct Raw{P p;array<int,L> a,b;int cycles;};
Raw compose(P a,P b){
 int dest[2*L],seen=0;Raw c{{},{},0};
 for(int i=0;i<L;i++){int x=a[i],y=b[i];dest[i]=(x<W?2*L+x:L+x-W);dest[i+L]=(y<W?W+y:2*L+y);}
 auto mark=[&](int x,int bit){if(x<L)c.a[x]=1<<bit;else c.b[x-L]=1<<bit;};
 for(int i=0;i<L;i++){
  int x=(i<W?i:i+L);while(x<2*L){assert(!(seen>>x&1));seen|=1<<x;mark(x,i);x=dest[x];}c.p[i]=x-2*L;
 }
 for(int i=0;i<2*L;i++)if(!(seen>>i&1)){int x=i;do{assert(x<2*L&&!(seen>>x&1));seen|=1<<x;mark(x,L+c.cycles);x=dest[x];}while(x!=i);c.cycles++;}
 assert(seen==(1<<(2*L))-1);return c;
}
struct Local {P p;array<int,MS> vals;int faces;};
vector<Local> local(){map<P,Local> out;
 for(int rotations=0;rotations<64;rotations++){
  int dest[18];for(int x=0;x<18;x++){
   int v=x/3,t=x%3,o=(t+1+(rotations>>v&1))%3;
   if(o==2)dest[x]=3*((v+3)%6)+2;
   else if(v<3)dest[x]=18+3*o+v;
   else dest[x]=3*(3+(v-3+(o==0?2:1))%3)+(1-o);
  }
  P p{};int comp[18];fill(comp,comp+18,-1);int cycles=0;
  for(int i=0;i<L;i++){
   int x=3*(i%3)+i/3;
   while(x<18){assert(comp[x]<0);comp[x]=i;x=dest[x];}p[i]=x-18;
  }
  for(int x=0;x<18;x++)if(comp[x]<0){int y=x;do{assert(y<18&&comp[y]<0);comp[y]=L+cycles;y=dest[y];}while(y!=x);cycles++;}
  if(!out.count(p)){Local z{};z.p=p;z.vals.fill(NEG);z.faces=NEG;out[p]=z;}
  auto& z=out[p];z.faces=max(z.faces,cycles);
  for(int m=0;m<729;m++){
   int b=m,mask=0;for(int v=0;v<6;v++){mask|=1<<comp[3*v+b%3];b/=3;}
   int mark=mask&(MS-1),sc=cycles-2*__builtin_popcount((unsigned)mask>>L);
   z.vals[mark]=max(z.vals[mark],sc);
  }
 }
 vector<Local> ret;int cnt=0;
 for(auto&[p,z]:out){for(int m=0;m<MS;m++)if(z.vals[m]!=NEG){for(int sub=m;sub;){sub=(sub-1)&m;if(z.vals[sub]>=z.vals[m]){z.vals[m]=NEG;break;}}if(z.vals[m]!=NEG)cnt++;}ret.push_back(z);}
 cerr<<"local permutations "<<ret.size()<<" options "<<cnt<<"\n";return ret;
}
int applybits(const array<int,L>& v,int m){int x=0;while(m){int b=__builtin_ctz(m);m&=m-1;x|=v[b];}return x;}
int closure(P p,int m,int twist){int seen=0,total=0;for(int i=0;i<L;i++)if(!(seen>>i&1)){int x=i,bit=0;do{assert(!(seen>>x&1));seen|=1<<x;bit|=m>>x&1;int j=p[x];x=j<W?W+(j+W-twist)%W:(j-W+twist)%W;}while(x!=i);total+=bit?-1:1;}return total;}
struct Transition{int dst,cycles,basefaces;array<int,MS> old;vector<pair<int,int>> add;};
struct Perm{P p;vector<Transition> t;array<int,MS> cl;};
int main(){
 int maxn=11;auto opts=local();assert(opts.size()==28);P id{};for(int i=0;i<L;i++)id[i]=(i+W)%L;
 vector<P> ps{id};unordered_map<uint32_t,int> ids{{key(id),0}};vector<Perm> perms;
 for(size_t i=0;i<ps.size();i++){
  Perm p{};p.p=ps[i];for(int m=0;m<MS;m++)p.cl[m]=closure(p.p,m,1);
  for(auto& opt:opts){Raw x=compose(p.p,opt.p);auto [it,fresh]=ids.emplace(key(x.p),ps.size());if(fresh)ps.push_back(x.p);
   Transition t{};t.dst=it->second;t.cycles=x.cycles;t.basefaces=opt.faces+x.cycles;t.old[0]=0;
   for(int m=1;m<MS;m++)t.old[m]=t.old[m&(m-1)]|x.a[__builtin_ctz(m)];
   map<int,int> adds;for(int m=0;m<MS;m++)if(opt.vals[m]!=NEG){int a=applybits(x.b,m);if(!adds.count(a)||adds[a]<opt.vals[m])adds[a]=opt.vals[m];}
   for(auto item:adds)t.add.push_back(item);p.t.push_back(move(t));
  }perms.push_back(move(p));
 }
 cerr<<"reachable permutations "<<perms.size()<<"\n";assert(perms.size()==720);
 int S=perms.size()*MS;vector<int>d(S,NEG),e(S),env(S,NEG),u(perms.size(),NEG),v(perms.size(),NEG);d[0]=u[0]=0;
 vector<int>active{0},next;vector<int> temp(MS);vector<vector<int>> H,E,U;H.push_back(d);E.push_back(env);U.push_back(u);
 vector<vector<int>> pred,basepred;pred.emplace_back();basepred.emplace_back();
 for(int n=1;n<=maxn;n++){
  fill(e.begin(),e.end(),NEG);fill(v.begin(),v.end(),NEG);vector<int> pre(S,-1),bpre(perms.size(),-1);
  for(int p=0;p<(int)perms.size();p++)if(u[p]!=NEG)for(auto&t:perms[p].t)if(u[p]+t.basefaces>v[t.dst]){v[t.dst]=u[p]+t.basefaces;bpre[t.dst]=p;}
  for(int i:active){int p=i/MS,m=i%MS,z=d[i];for(const auto&t:perms[p].t){int base=t.dst*MS;int old=t.old[m];
    for(auto [add,w]:t.add){int x=old|add,dst=base+(x&(MS-1));int value=z+w+t.cycles-2*__builtin_popcount((unsigned)x>>L);if(value>e[dst]){e[dst]=value;pre[dst]=i;}}
  }}
  next.clear();int best=NEG,basebest=NEG,idx=-1,bidx=-1;
  for(int p=0;p<(int)perms.size();p++){
   if(v[p]!=NEG&&v[p]+perms[p].cl[0]>basebest){basebest=v[p]+perms[p].cl[0];bidx=p;}
   int base=p*MS;for(int m=0;m<MS;m++){
    int val=e[base+m],sub=NEG;for(int a=m;a;a&=a-1)sub=max(sub,temp[m^(a&-a)]);
    temp[m]=max(val,sub);env[base+m]=temp[m];
    if(val>sub){next.push_back(base+m);int b=val+perms[p].cl[m];if(b>best){best=b;idx=base+m;}}
    else e[base+m]=NEG;
   }
  }
  d.swap(e);active.swap(next);u.swap(v);H.push_back(d);E.push_back(env);U.push_back(u);pred.push_back(move(pre));basepred.push_back(move(bpre));
  assert(best==3*n-2*((3*n+2)/4));
  assert(basebest==3*n+2-2*((n-1)/2));
  cout<<"m="<<n<<" cone="<<(3*n-best)/2<<" base="<<1+(3*n-basebest)/2<<" nondom="<<active.size()<<"\n";
  if(n==11){int c=0;for(int i=0;i<S;i++)if(env[i]!=NEG){assert(E[7][i]!=NEG&&env[i]<=E[7][i]+6);c++;}cout<<"E11 <= E7 + 6 on "<<c<<" finite entries\n";}
  if(n==7){int c=0;for(int i=0;i<(int)perms.size();i++)if(u[i]!=NEG){assert(U[5][i]!=NEG&&u[i]<=U[5][i]+4);c++;}cout<<"U7 <= U5 + 4 on "<<c<<" finite entries\n";}
  if(n>=8){vector<int> path(n+1);path[n]=idx;
    for(int j=n;j>0;j--){path[j-1]=pred[j][path[j]];assert(path[j-1]>=0);}
    assert(path[0]==0);bool found=false;for(int j=0;j+4<=n;j++)if(path[j]==path[j+4]&&H[j+4][path[j+4]]==H[j][path[j]]+6){cout<<"cone pump: m="<<n<<", start="<<j<<", state="<<path[j]<<"\n";found=true;break;}assert(found);
  }
  if(n==7||n==8){vector<int> path(n+1);path[n]=bidx;
    for(int j=n;j>0;j--){path[j-1]=basepred[j][path[j]];assert(path[j-1]>=0);}
    assert(path[0]==0);bool found=false;for(int j=0;j+2<=n;j++)if(path[j]==path[j+2]&&U[j+2][path[j+2]]==U[j][path[j]]+4){cout<<"base pump: m="<<n<<", start="<<j<<", state="<<path[j]<<"\n";found=true;break;}assert(found);
  }

 }
}
