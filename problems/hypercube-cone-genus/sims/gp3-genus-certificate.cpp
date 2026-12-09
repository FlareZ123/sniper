// Exact all-n ordinary and cone genus certificate for GP(n,3).
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <unordered_map>
#include <vector>
using namespace std;
constexpr int K=3,W=K+1,L=2*W,MS=1<<L,NEG=-30000;
using P=array<uint8_t,L>;
struct State{P p;uint8_t m;};
uint32_t key(P p){uint32_t k=0;for(int i=0;i<L;i++)k|=uint32_t(p[i])<<(3*i);return k;}
struct Raw{P p;array<uint16_t,L> a,b;int cycles;};
Raw compose(P a,P b){
 int dest[2*L],seen=0;Raw c{{},{},{},0};
 for(int i=0;i<L;i++){int x=a[i],y=b[i];dest[i]=(x<W?2*L+x:L+x-W);dest[i+L]=(y<W?W+y:2*L+y);}
 auto mark=[&](int x,int bit){if(x<L)c.a[x]=1<<bit;else c.b[x-L]=1<<bit;};
 for(int i=0;i<L;i++){
  int x=(i<W?i:i+L);while(x<2*L){assert(!(seen>>x&1));seen|=1<<x;mark(x,i);x=dest[x];}c.p[i]=x-2*L;
 }
 for(int i=0;i<2*L;i++)if(!(seen>>i&1)){int x=i;do{assert(x<2*L&&!(seen>>x&1));seen|=1<<x;mark(x,L+c.cycles);x=dest[x];}while(x!=i);c.cycles++;}
 assert(seen==(1<<(2*L))-1);return c;
}
struct Local{P p;array<uint8_t,9> masks;};
vector<Local> local(){vector<Local> out;
 for(int ou=1;ou<=2;ou++)for(int ov=1;ov<=2;ov++){
  Local t{};for(int j=2;j<W;j++){t.p[j]=W+j-1;t.p[W+j-1]=j;}
  for(int mu=0;mu<3;mu++)for(int mv=0;mv<3;mv++){
   int mask=0;for(int i:{0,1,W,2*W-1}){
    int v=(i==1||i==2*W-1),slot=(i>=W),bit=0;
    for(int steps=0;;steps++){assert(steps<=1);bit|=slot==(v?mv:mu);int o=(slot+(v?ov:ou))%3;
      if(o==2){v^=1;slot=2;continue;}t.p[i]=v?(o==0?1:2*W-1):(o==0?0:W);mask|=bit<<i;break;
    }
   }
   t.masks[3*mu+mv]=mask;
  }out.push_back(t);
 }return out;
}
struct Transition{int dst;uint8_t cycles,nb;array<uint16_t,MS> old;array<uint16_t,9> add;};
struct Perm{P p;array<Transition,4> t;array<int8_t,MS> cl;};
uint16_t applybits(const array<uint16_t,L>& v,int m){uint16_t x=0;while(m){int b=__builtin_ctz(m);m&=m-1;x|=v[b];}return x;}
int closure(P p,int m){int seen=0,total=0;for(int i=0;i<L;i++)if(!(seen>>i&1)){int x=i,bit=0;do{assert(!(seen>>x&1));seen|=1<<x;bit|=m>>x&1;x=(p[x]+W)%L;}while(x!=i);total+=bit?-1:1;}return total;}
int base_genus(int n){
 int q=n/20,r=n%20;int g=4*q+(r==0?0:r<=3?1:r<=9?2:r<=13?3:4);
 const vector<int> exceptions={7,8,9,10,11,12,14,15,16,17,18,21,22,24,25,26,27,28,30,31,34,35,36,37,44,45,46,50,54,55,56,64,65,74,84};
 return g-binary_search(exceptions.begin(),exceptions.end(),n);
}
int cone_genus(int n){
 if(n<=18){const int a[]={2,3,2,3,4,3,4,4,4,5,5,5};assert(n>=7);return a[n-7];}
 int q=n/8,r=n%8;return 2*q+(r==0?1:r<=5?2:3);
}
void base_cert(const vector<Perm>&perms){
 int S=perms.size();vector<int>d(S,NEG),e(S),cl(S);d[0]=0;for(int p=0;p<S;p++)cl[p]=perms[p].cl[0];
 vector<vector<int>> history{d},pred(1);vector<char> pump(S,0);
 for(int n=1;n<=139;n++){
  fill(e.begin(),e.end(),NEG);pred.emplace_back(S,-1);auto &pr=pred.back();
  for(int p=0;p<S;p++)if(d[p]!=NEG)for(auto&t:perms[p].t){int v=d[p]+t.cycles;if(v>e[t.dst]){e[t.dst]=v;pr[t.dst]=p;}}
  d.swap(e);history.push_back(d);int best=NEG,idx=-1;for(int p=0;p<S;p++)if(d[p]!=NEG&&d[p]+cl[p]>best){best=d[p]+cl[p];idx=p;}
  if(n>=7)assert(best==n+2-2*base_genus(n));
  if(n==120){int finite=0;for(int p=0;p<S;p++)if(d[p]!=NEG){finite++;assert(history[100][p]!=NEG&&d[p]<=history[100][p]+12);}assert(finite==40032);}
  if(100<=n&&n<=139){vector<int> path(n+1);path[n]=idx;for(int k=n;k>0;k--){path[k-1]=pred[k][path[k]];assert(path[k-1]>=0);}assert(path[0]==0);
   for(int k=0;k+20<=n;k++)if(path[k]==path[k+20]&&history[k+20][path[k+20]]-history[k][path[k]]==12)pump[path[k]]=1;
  }
 }
 assert(count(pump.begin(),pump.end(),1)==200);
 fill(d.begin(),d.end(),NEG);d[0]=0;vector<int> dm(S,NEG),em(S);if(pump[0])dm[0]=0;
 for(int n=1;n<=119;n++){
  fill(e.begin(),e.end(),NEG);fill(em.begin(),em.end(),NEG);
  for(int p=0;p<S;p++)if(d[p]!=NEG)for(auto&t:perms[p].t){e[t.dst]=max(e[t.dst],d[p]+t.cycles);int z=pump[t.dst]?d[p]:dm[p];if(z!=NEG)em[t.dst]=max(em[t.dst],z+t.cycles);}
  d.swap(e);dm.swap(em);
  if(n>=100){int best=NEG;for(int p=0;p<S;p++)if(dm[p]!=NEG)best=max(best,dm[p]+cl[p]);assert(best==n+2-2*base_genus(n));}
 }
 cout<<"BASE PASS: D120<=D100+12; 200 pumpable states; all 20 residues"<<endl;
}
void cone_cert(const vector<Perm>&perms){
 int S=perms.size()*MS;vector<int16_t>d(S,NEG),e(S),env(S,NEG),upper(S,NEG);d[0]=0;
 vector<int>active{0},next;vector<int16_t> temp(MS);
 vector<uint32_t> pr(S);vector<vector<int>> keys(1);vector<vector<uint32_t>> pred(1);
 vector<vector<int>> paths,weights;
 const int expected_changes[]={8436431,57390,6010,212,0};
 for(int n=1;n<=56;n++){
  fill(e.begin(),e.end(),NEG);if(n<=47)fill(pr.begin(),pr.end(),UINT32_MAX);
  for(int i:active){int p=i/MS,m=i%MS,z=d[i];for(const auto&t:perms[p].t){int base=t.dst*MS;uint16_t old=t.old[m];
   for(int j=0;j<t.nb;j++){int x=old|t.add[j],dst=base+(x&(MS-1));int v=z+t.cycles-2*__builtin_popcount((unsigned)x>>L);if(v>e[dst]){e[dst]=v;if(n<=47){int w=v-z;assert(i<(1<<24)&&w>=-16&&w<16);pr[dst]=uint32_t(i)|(uint32_t(w+16)<<24);}}}
  }}
  next.clear();int best=NEG,idx=-1;
  for(int p=0;p<(int)perms.size();p++){
   int base=p*MS;for(int m=0;m<MS;m++){
    int v=e[base+m],sub=NEG;for(int a=m;a;a&=a-1)sub=max(sub,(int)temp[m^(a&-a)]);
    temp[m]=max(v,sub);env[base+m]=temp[m];
    if(v>sub){next.push_back(base+m);int b=v+perms[p].cl[m];if(b>best){best=b;idx=base+m;}}
    else e[base+m]=NEG;
   }
  }
  d.swap(e);active.swap(next);
  if(n>=7)assert(best==n-2*cone_genus(n));
  if(n<=47){keys.push_back(active);pred.emplace_back();auto&v=pred.back();v.reserve(active.size());for(int i:active){assert(pr[i]!=UINT32_MAX);v.push_back(pr[i]);}}
  if(40<=n&&n<=47){vector<int>path(n+1),weight(n+1);path[n]=idx;
   for(int j=n;j>0;j--){auto it=lower_bound(keys[j].begin(),keys[j].end(),path[j]);assert(it!=keys[j].end()&&*it==path[j]);uint32_t z=pred[j][it-keys[j].begin()];path[j-1]=z&0xffffff;weight[j]=int(z>>24)-16;}
   assert(path[0]==0);paths.push_back(path);weights.push_back(weight);
  }
  if(n==47){keys.clear();pred.clear();vector<char> pump(S,0);
   for(int i=0;i<8;i++){auto&p=paths[i];auto&w=weights[i];for(int k=0;k+8<(int)p.size();k++){int z=0;for(int j=k+1;j<=k+8;j++)z+=w[j];if(p[k]==p[k+8]&&z==4)pump[p[k]]=1;}}
   assert(count(pump.begin(),pump.end(),1)==21);
   for(auto&p:paths)assert(any_of(p.begin(),p.end(),[&](int i){return pump[i];}));
   cout<<"CONE: 21 pumpable states; all eight residues"<<endl;
  }
  if(n>=24&&n%8==0){int changed=0,finite=0,shift=(n-24)/2;for(int i=0;i<S;i++)if(env[i]!=NEG){finite++;int z=env[i]-shift;if(z>upper[i]){upper[i]=z;changed++;}}
   assert(changed==expected_changes[(n-24)/8]);cout<<"ENVELOPE "<<n<<" changed "<<changed<<" finite "<<finite<<endl;
  }
 }
 cout<<"CONE PASS: E56<=max(E24+16,E32+12,E40+8,E48+4), all eight residues"<<endl;
}
int main(){
 auto opts=local();P id{};for(int i=0;i<L;i++)id[i]=(i+W)%L;
 vector<P> ps{id};unordered_map<uint32_t,int> ids{{key(id),0}};
 vector<Perm> perms;
 for(size_t i=0;i<ps.size();i++){
  Perm p{};p.p=ps[i];for(int m=0;m<MS;m++)p.cl[m]=closure(p.p,m);
  for(int o=0;o<4;o++){
   Raw x=compose(p.p,opts[o].p);auto [it,fresh]=ids.emplace(key(x.p),ps.size());if(fresh)ps.push_back(x.p);
   Transition&t=p.t[o];t.dst=it->second;t.cycles=x.cycles;t.old[0]=0;
   for(int m=1;m<MS;m++)t.old[m]=t.old[m&(m-1)]|x.a[__builtin_ctz(m)];
   t.nb=0;for(int j=0;j<9;j++){uint16_t a=applybits(x.b,opts[o].masks[j]);if(find(t.add.begin(),t.add.begin()+t.nb,a)==t.add.begin()+t.nb)t.add[t.nb++]=a;}
  }perms.push_back(move(p));
 }
 assert(perms.size()==40320);cout<<"40320 permutations, 10321920 marked states"<<endl;
 base_cert(perms);cone_cert(perms);
}
