// Width-four specialization of Agent20's GP(3m,m) tangle DP.
// Exact all-order certificate with C4 rail symmetry.
// Build: g++ -std=c++17 -O3 -fopenmp gp4ratio-genus-certificate.cpp -o cert
// Run: OMP_NUM_THREADS=4 ./cert
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <unordered_map>
#include <map>
#include <vector>
#include <cstdlib>
#include <chrono>
#include <omp.h>
using namespace std;
constexpr int W=4,L=2*W,MS=1<<L,NEG=-30000;
using P=array<int,L>;using I=int16_t;
uint32_t key(const P& p){uint32_t k=0;for(int i=0;i<L;i++)k|=uint32_t(p[i])<<(3*i);return k;}
int relabel(int i,int r){return (i/W)*W+(i%W+r)%W;}
P shift(const P&p,int r){P q{};for(int i=0;i<L;i++)q[relabel(i,r)]=relabel(p[i],r);return q;}
int shiftmask(int m,int r){int x=0;for(int i=0;i<L;i++)if(m>>i&1)x|=1<<relabel(i,r);return x;}
pair<P,int> canonical(const P&p){P q=p;int r=0;for(int s=1;s<W;s++){P x=shift(p,s);if(x<q){q=x;r=s;}}return {q,r};}
struct Raw{P p;array<int,L> a,b;int cycles;};
Raw compose(const P&a,const P&b){
 int dest[2*L],seen=0;Raw c{{},{},0};
 for(int i=0;i<L;i++){int x=a[i],y=b[i];dest[i]=(x<W?2*L+x:L+x-W);dest[i+L]=(y<W?W+y:2*L+y);}
 auto mark=[&](int x,int bit){if(x<L)c.a[x]=1<<bit;else c.b[x-L]=1<<bit;};
 for(int i=0;i<L;i++){
  int x=(i<W?i:i+L);while(x<2*L){assert(!(seen>>x&1));seen|=1<<x;mark(x,i);x=dest[x];}c.p[i]=x-2*L;
 }
 for(int i=0;i<2*L;i++)if(!(seen>>i&1)){int x=i;do{assert(x<2*L&&!(seen>>x&1));seen|=1<<x;mark(x,L+c.cycles);x=dest[x];}while(x!=i);c.cycles++;}
 assert(seen==(1<<(2*L))-1);return c;
}
struct Local {P p;array<I,MS> vals;int faces;};
vector<Local> local(){map<P,Local> out;
 int nm=1;for(int i=0;i<2*W;i++)nm*=3;
 for(int rotations=0;rotations<(1<<(2*W));rotations++){
  int dest[6*W];for(int x=0;x<6*W;x++){
   int v=x/3,t=x%3,o=(t+1+(rotations>>v&1))%3;
   if(o==2)dest[x]=3*((v+W)%(2*W))+2;
   else if(v<W)dest[x]=6*W+W*o+v;
   else dest[x]=3*(W+(v-W+(o==0?W-1:1))%W)+(1-o);
  }
  P p{};int comp[6*W];fill(comp,comp+6*W,-1);int cycles=0;
  for(int i=0;i<L;i++){
   int x=3*(i%W)+i/W;
   while(x<6*W){assert(comp[x]<0);comp[x]=i;x=dest[x];}p[i]=x-6*W;
  }
  for(int x=0;x<6*W;x++)if(comp[x]<0){int y=x;do{assert(y<6*W&&comp[y]<0);comp[y]=L+cycles;y=dest[y];}while(y!=x);cycles++;}
  if(!out.count(p)){Local z{};z.p=p;z.vals.fill(NEG);z.faces=NEG;out[p]=z;}
  auto& z=out[p];z.faces=max(z.faces,cycles);
  for(int m=0;m<nm;m++){
   int b=m,mask=0;for(int v=0;v<2*W;v++){mask|=1<<comp[3*v+b%3];b/=3;}
   int mark=mask&(MS-1),sc=cycles-2*__builtin_popcount((unsigned)mask>>L);
   z.vals[mark]=max(z.vals[mark],I(sc));
  }
 }
 vector<Local> ret;int cnt=0;
 for(auto&[p,z]:out){for(int m=0;m<MS;m++)if(z.vals[m]!=NEG){for(int sub=m;sub;){sub=(sub-1)&m;if(z.vals[sub]>=z.vals[m]){z.vals[m]=NEG;break;}}if(z.vals[m]!=NEG)cnt++;}ret.push_back(z);}
 cerr<<"local permutations "<<ret.size()<<" options "<<cnt<<"\n";assert(ret.size()==144&&cnt==1600);return ret;
}
int applybits(const array<int,L>& v,int m){int x=0;while(m){int b=__builtin_ctz(m);m&=m-1;x|=v[b];}return x;}
int closure(const P&p,int m,int twist){int seen=0,total=0;for(int i=0;i<L;i++)if(!(seen>>i&1)){int x=i,bit=0;do{assert(!(seen>>x&1));seen|=1<<x;bit|=m>>x&1;int j=p[x];x=j<W?W+(j+W-twist)%W:(j-W+twist)%W;}while(x!=i);total+=bit?-1:1;}return total;}
struct Transition{int dst;uint8_t cycles,basefaces;array<uint16_t,MS> old;vector<pair<uint16_t,I>> add;};
struct Perm{P p;vector<Transition> t;array<I,MS> cl;vector<int> stab;};
int main(int argc,char**argv){
 const int maxn=13;auto opts=local();P id{};for(int i=0;i<L;i++)id[i]=(i+W)%L;
 assert(canonical(id).first==id);
 vector<P> ps{id};unordered_map<uint32_t,int> ids{{key(id),0}};
 for(size_t i=0;i<ps.size();i++)for(auto&opt:opts){P p=canonical(compose(ps[i],opt.p).p).first;auto [it,fresh]=ids.emplace(key(p),ps.size());if(fresh)ps.push_back(p);}
 cerr<<"canonical reachable permutations "<<ps.size()<<"\n";assert(ps.size()==10192);
 vector<Perm> perms(ps.size());
 #pragma omp parallel for schedule(dynamic,8)
 for(int i=0;i<(int)ps.size();i++){
  Perm p{};p.p=ps[i];for(int m=0;m<MS;m++)p.cl[m]=closure(p.p,m,1);
  for(int r=1;r<W;r++)if(shift(p.p,r)==p.p)p.stab.push_back(r);
  for(auto& opt:opts){Raw x=compose(p.p,opt.p);auto [q,r]=canonical(x.p);
   auto transform=[&](int m){return (m&~(MS-1))|shiftmask(m&(MS-1),r);};
   for(int j=0;j<L;j++){x.a[j]=transform(x.a[j]);x.b[j]=transform(x.b[j]);}
   Transition t{};t.dst=ids.at(key(q));t.cycles=x.cycles;t.basefaces=opt.faces+x.cycles;t.old[0]=0;
   for(int m=1;m<MS;m++)t.old[m]=t.old[m&(m-1)]|x.a[__builtin_ctz(m)];
   map<int,int> adds;for(int m=0;m<MS;m++)if(opt.vals[m]!=NEG){int a=applybits(x.b,m);if(!adds.count(a)||adds[a]<opt.vals[m])adds[a]=opt.vals[m];}
   for(auto [a,w]:adds){bool dominated=false;for(auto [b,v]:adds)if(a!=b&&(a&b)==b&&v>=w){dominated=true;break;}if(!dominated)t.add.emplace_back(a,w);}
   p.t.push_back(move(t));
  }
  perms[i]=move(p);
 }
 cerr<<"transitions built\n";
 int S=perms.size()*MS,NP=perms.size(),nt=omp_get_max_threads();
 vector<I>d(S,NEG),e(S),env(S,NEG),u(NP,NEG),v(NP,NEG);d[0]=u[0]=0;
 vector<vector<I>> tmp(nt,vector<I>(S,NEG)),utmp(nt,vector<I>(NP,NEG));
 vector<vector<int>> ptmp(nt,vector<int>(S,-1)),uptmp(nt,vector<int>(NP,-1));
 vector<vector<I>> H,E,U;H.push_back(d);E.push_back(d);U.push_back(u);
 vector<vector<int>> pred,basepred;pred.emplace_back();basepred.emplace_back();
 vector<int> activep{0};vector<vector<int>> active(NP);active[0].push_back(0);
 for(int n=1;n<=maxn;n++){
  auto start=chrono::steady_clock::now();
  #pragma omp parallel
  {
   int t=omp_get_thread_num();fill(tmp[t].begin(),tmp[t].end(),NEG);fill(utmp[t].begin(),utmp[t].end(),NEG);
   #pragma omp for schedule(dynamic,8)
   for(int p=0;p<NP;p++)if(u[p]!=NEG)for(auto&tr:perms[p].t){I val=u[p]+tr.basefaces;if(val>utmp[t][tr.dst]||(val==utmp[t][tr.dst]&&p<uptmp[t][tr.dst])){utmp[t][tr.dst]=val;uptmp[t][tr.dst]=p;}}
   #pragma omp for schedule(dynamic,4)
   for(int ap=0;ap<(int)activep.size();ap++){
    int p=activep[ap];
    for(auto&tr:perms[p].t){int base=tr.dst*MS;for(int m:active[p]){int z=d[p*MS+m],old=tr.old[m];
     for(auto [add,w]:tr.add){int x=old|add,dst=base+(x&(MS-1));I value=z+w+tr.cycles-2*__builtin_popcount((unsigned)x>>L);if(value>tmp[t][dst]||(value==tmp[t][dst]&&p*MS+m<ptmp[t][dst])){tmp[t][dst]=value;ptmp[t][dst]=p*MS+m;}}
    }}
   }
  }
  vector<int> pre(S,-1),bpre(NP,-1);
  #pragma omp parallel for
  for(int i=0;i<S;i++){I z=NEG;int k=-1;for(int t=0;t<nt;t++)if(tmp[t][i]>z||(tmp[t][i]==z&&z!=NEG&&ptmp[t][i]<k)){z=tmp[t][i];k=ptmp[t][i];}e[i]=z;pre[i]=k;}
  for(int p=0;p<NP;p++){I z=NEG;int k=-1;for(int t=0;t<nt;t++)if(utmp[t][p]>z||(utmp[t][p]==z&&z!=NEG&&uptmp[t][p]<k)){z=utmp[t][p];k=uptmp[t][p];}v[p]=z;bpre[p]=k;}
  #pragma omp parallel for
  for(int p=0;p<NP;p++)if(!perms[p].stab.empty()){
   int base=p*MS;array<I,MS> old{};array<int,MS> op{};
   copy(e.begin()+base,e.begin()+base+MS,old.begin());copy(pre.begin()+base,pre.begin()+base+MS,op.begin());
   for(int m=0;m<MS;m++)for(int r:perms[p].stab){int x=shiftmask(m,r);if(old[x]>e[base+m]||(old[x]==e[base+m]&&old[x]!=NEG&&op[x]<pre[base+m])){e[base+m]=old[x];pre[base+m]=op[x];}}
  }
  #pragma omp parallel for
  for(int p=0;p<NP;p++){
   active[p].clear();int base=p*MS;array<I,MS> te{};
   for(int m=0;m<MS;m++){
    I val=e[base+m],sub=NEG;for(int a=m;a;a&=a-1)sub=max(sub,te[m^(a&-a)]);
    te[m]=max(val,sub);env[base+m]=te[m];if(val>sub)active[p].push_back(m);else e[base+m]=NEG;
   }
  }
  activep.clear();int best=NEG,basebest=NEG,idx=-1,bidx=-1;long total=0;
  for(int p=0;p<NP;p++){
   if(v[p]!=NEG&&v[p]+perms[p].cl[0]>basebest){basebest=v[p]+perms[p].cl[0];bidx=p;}
   if(!active[p].empty())activep.push_back(p);total+=active[p].size();
   for(int m:active[p]){int b=e[p*MS+m]+perms[p].cl[m];if(b>best){best=b;idx=p*MS+m;}}
  }
  d.swap(e);u.swap(v);H.push_back(d);E.push_back(env);U.push_back(u);pred.push_back(move(pre));basepred.push_back(move(bpre));
  cout<<"m="<<n<<" S="<<best<<" F="<<basebest<<" cone="<<(W*n-best)/2<<" base="<<1+(W*n-basebest)/2<<" nondom="<<total<<" time="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n"<<flush;
  assert((W*n-best)%2==0&&(W*n-basebest)%2==0);
  // Every finite graph value in the prefix is verified against the formula.
  const int c=n+((n>=5)&&(n%2));
  const int b=n<=2?0:n==4?2:n/2+1;
  assert(best==W*n-2*c&&basebest==W*n+2-2*b);
  // Componentwise upper recurrence, then monotonicity gives every larger n.
  if(n==12){int cnt=0;for(int i=0;i<S;i++)if(env[i]!=NEG){assert(E[10][i]!=NEG&&env[i]<=E[10][i]+4);cnt++;}cout<<"E12 <= E10+4 on "<<cnt<<" finite entries\n";}
  if(n==8){int cnt=0;for(int p=0;p<NP;p++)if(u[p]!=NEG){assert(U[6][p]!=NEG&&u[p]<=U[6][p]+6);cnt++;}cout<<"U8 <= U6+6 on "<<cnt<<" finite entries\n";}
  vector<int> path(n+1),bp(n+1);path[n]=idx;bp[n]=bidx;
  for(int j=n;j>0;j--){path[j-1]=pred[j][path[j]];bp[j-1]=basepred[j][bp[j]];assert(path[j-1]>=0&&bp[j-1]>=0);}
  assert(path[0]==0&&bp[0]==0);
  if(n==12||n==13){bool ok=false;for(int j=0;j+2<=n;j++)if(path[j]==path[j+2]&&H[j+2][path[j+2]]==H[j][path[j]]+4){cout<<"cone pump n="<<n<<" at "<<j<<" state "<<path[j]<<"\n";ok=true;break;}assert(ok);}
  if(n==8||n==9){bool ok=false;for(int j=0;j+2<=n;j++)if(bp[j]==bp[j+2]&&U[j+2][bp[j+2]]==U[j][bp[j]]+6){cout<<"base pump n="<<n<<" at "<<j<<" state "<<bp[j]<<"\n";ok=true;break;}assert(ok);}
 }
 cout<<"All-order GP(4m,m) certificate PASS\n";
}
