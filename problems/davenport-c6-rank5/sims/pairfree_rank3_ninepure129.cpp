
#include <array>
#include <vector>
#include <set>
#include <map>
#include <algorithm>
#include <iostream>
#include <cassert>
#include <cstdint>
#include <numeric>
using namespace std;
using U=__uint128_t;
int ctz(U x){return (uint64_t)x?__builtin_ctzll((uint64_t)x):64+__builtin_ctzll((uint64_t)(x>>64));}
int add3[27][27],neg3[27],coords[27][3];
void init(){for(int a=0;a<27;a++){coords[a][0]=a%3;coords[a][1]=a/3%3;coords[a][2]=a/9;neg3[a]=(3-coords[a][0])%3+3*((3-coords[a][1])%3)+9*((3-coords[a][2])%3);}for(int a=0;a<27;a++)for(int b=0;b<27;b++)add3[a][b]=(coords[a][0]+coords[b][0])%3+3*((coords[a][1]+coords[b][1])%3)+9*((coords[a][2]+coords[b][2])%3);}
int pc(unsigned m){return __builtin_popcount(m);}
int perm3(int a,int b,int c){int p=0;for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i!=j)p+=coords[a][i]*coords[b][j]*coords[c][3-i-j];return p%3;}
struct Row{
 U one=0,two=0;
 void add(Row r){U a=one,b=two,c=r.one,d=r.two;one=(a&~(c|d))|(c&~(a|b))|(b&d);two=(b&~(c|d))|(d&~(a|b))|(a&c);}
 void neg(){swap(one,two);}
 bool zero()const{return !(one|two);}
 int pivot()const{return ctz(one|two);}
 void set(int j,int x){if(x==1)one|=U(1)<<j;else if(x==2)two|=U(1)<<j;}
};
struct Basis{
 array<Row,128> b{};
 int rank=0;
 void add(Row r){while(!r.zero()){int j=r.pivot();if(b[j].zero()){if(r.two>>j&1)r.neg();b[j]=r;rank++;return;}Row s=b[j];if(r.one>>j&1)s.neg();r.add(s);}}
 bool contains(Row r)const{while(!r.zero()){int j=r.pivot();if(b[j].zero())return false;Row s=b[j];if(r.one>>j&1)s.neg();r.add(s);}return true;}
};
int delta[3][3]={{1,0,2},{0,2,2},{0,1,2}}; // delta[t][exponent]
struct Profile{int parity;vector<int>d;unsigned witness;};
struct Case{
 vector<int> B,H,A,outside; vector<unsigned> rows;vector<Profile> profiles;
 vector<array<int,3>> mon;vector<int>deg;
 Case(vector<int> ex,bool virtualBlock=false){
  B={1,2,3};B.insert(B.end(),ex.begin(),ex.end());if(virtualBlock)B.push_back(ex[0]^ex[1]^ex[2]);
  set<int> hs{0};for(int g:B){auto t=hs;for(int h:t)hs.insert(g^h);}H={hs.begin(),hs.end()};
  set<vector<int>> seen;
  for(int a=0;a<32;a++){vector<int> v;for(int g:H)v.push_back(pc(a&g)%2);if(seen.insert(v).second)A.push_back(a);}
  for(int g=1;g<=27;g++)if(virtualBlock?!(g<=3||(g>=4&&g<=7)||(g>=24&&g<=27)):find(B.begin(),B.end(),g)==B.end())outside.push_back(g);
  for(int a=0;a<32;a++){unsigned v=0;for(int j=0;j<(int)outside.size();j++)if(pc(a&outside[j])%2)v|=1u<<j;rows.push_back(v);}
  for(int x=0;x<3;x++)for(int y=0;y<3;y++)for(int z=0;z<3;z++){mon.push_back({x,y,z});deg.push_back(x+y+z);}
 }
 void makeProfiles(const vector<unsigned>& ws){
  for(unsigned w:ws){
   vector<int>d(A.size(),outside.size());
   assert(w<(1u<<outside.size()));
   for(int i=0;i<(int)A.size();i++)for(int a=0;a<32;a++){
    bool yes=true;for(int h:H)if(pc((a^A[i])&h)%2){yes=false;break;}
    if(yes)d[i]=min(d[i],pc(w^rows[a]));
   }
   profiles.push_back({pc(w)%2,d,w});
  }
 }
 int check(array<int,4> ex){
  int y[7]={1,3,9,ex[0],ex[1],ex[2],ex[3]};
  int G=0,T=0;
  vector<pair<int,int>> S{{0,0}};
  for(int j=0;j<(int)B.size();j++){
   G^=B[j];T=add3[T][y[j]];
   int k=S.size();
   if(find(S.begin(),S.end(),make_pair(B[j],neg3[y[j]]))!=S.end())return -1; // nonempty zero block
   for(int l=0;l<k;l++)S.push_back({S[l].first^B[j],add3[S[l].second][y[j]]});
   sort(S.begin(),S.end());S.erase(unique(S.begin(),S.end()),S.end());
  }
  // no ternary-zero single/pair by A49
  for(int i=0;i<6;i++)for(int j=i+1;j<6;j++)if(add3[y[i]][y[j]]==0)return -1;
  for(auto &s:S)s.second=neg3[s.second];
  Row targ[2];
  for(int j=0;j<(int)S.size();j++){
   bool e=S[j]==make_pair(0,0),f=S[j]==make_pair(G,neg3[T]);
   targ[0].set(j,(e+f)%3);targ[1].set(j,(e+2*f)%3);
  }
  vector<array<Row,27>> rr(A.size());
  for(int a=0;a<(int)A.size();a++)for(int e=0;e<27;e++)for(int j=0;j<(int)S.size();j++){
   auto [g,t]=S[j];int v=pc(A[a]&g)%2?2:1;
   for(int k=0;k<3;k++)v=v*delta[coords[t][k]][mon[e][k]]%3;
   rr[a][e].set(j,v);
  }
  for(int p=0;p<(int)profiles.size();p++){
   auto &pr=profiles[p];Basis b;
   for(int a=0;a<(int)A.size();a++){
    for(int e=0;e<27;e++)if(deg[e]>=pr.d[a]-4)b.add(rr[a][e]);
    if(b.rank==(int)S.size())break;
   }
   if(!b.contains(targ[pr.parity]))return p+1;
  }
  return 0;
 }
};


int sum(int a,int b){return add3[a][b];}
int gb[24];
vector<array<int,7>> Es[2];
// for each (p1,p2,p3,i) store J and K
void setup(){
 for(int i=0;i<24;i++){int j=i/8,k=i%8;gb[i]=(4*(j+1))^(k<4?k:(28^(k-4)));}
 int where[32];fill(where,where+32,-1);for(int i=0;i<24;i++)where[gb[i]]=i;
 for(int p=0;p<8;p++)for(int q=8;q<16;q++){int r=where[gb[p]^gb[q]];assert(r>=16);int ps[3]={p,q,r};
  for(int i=0;i<3;i++){array<int,7> j,k;int h=0;for(int u:ps)j[h++]=u;int op=((ps[i]%8)^4)&4;for(int a=0;a<4;a++)j[h++]=8*i+op+a;assert(h==7);h=0;k[h++]=ps[i];
   for(int t=0;t<3;t++)if(t!=i){int fs=(ps[t]%8)&4;for(int a=0;a<4;a++){int u=8*t+fs+a;if(u!=ps[t])k[h++]=u;}}
   assert(h==7);Es[0].push_back(j);Es[1].push_back(k);
  }
 }
 assert(Es[0].size()==192);
}

#include <bitset>
using Bits=bitset<216>;
int gadd[216][216],gneg[216];
struct State{
 int T;array<int,4> h,v;int puremask=0;vector<int>E,O;Bits e,o;
};
vector<State> byT[27];
vector<int> C;
Bits mink(vector<int>a,vector<int>b){Bits r;for(int x:a)for(int y:b)r.set(gadd[x][y]);return r;}
vector<int> items(Bits b){vector<int>r;for(int i=0;i<216;i++)if(b[i])r.push_back(i);return r;}
Bits neg(Bits b){Bits r;for(int i=0;i<216;i++)if(b[i])r.set(gneg[i]);return r;}
bool opp(const State &a,const State &b){for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(a.v[i]==neg3[b.v[j]])return true;return false;}
bool purecap(const array<State,3>& a){
 int pv[24]={};
 for(int i=0;i<3;i++)for(int j=0;j<3;j++)pv[8*i+a[i].h[j]]=a[i].v[j];
 for(int i=0;i<192;i++){
  bool bad[2]={};
  for(int j=0;j<2;j++){int t[7],n=0;for(int u:Es[j][i])if(pv[u])t[n++]=pv[u];bad[j]=n>=4||(n==3&&perm3(t[0],t[1],t[2])==0);}
  if(bad[0]&&bad[1])return false;
 }
 return true;
}
bool badtrip(const array<State,3>&a){
 int h[12]={1,2,3},v[12]={1,3,9},p=3;
 for(int i=0;i<3;i++)for(int j=0;j<3;j++){h[p]=gb[8*i+a[i].h[j]];v[p++]=a[i].v[j];}
 for(int i=0;i<12;i++)for(int j=i+1;j<12;j++)for(int k=j+1;k<12;k++)if((h[i]^h[j]^h[k])<4&&sum(sum(v[i],v[j]),v[k])==0)return true;
 return false;
}
bool atom4(int x,int y,int z){int v[4]={13,x,y,z};if(sum(sum(13,x),sum(y,z)))return false;for(int m=1;m<15;m++){int t=0;for(int i=0;i<4;i++)if(m>>i&1)t=sum(t,v[i]);if(!t)return false;}return true;}

int hmap(int h,array<int,3> p,int w,int t){return ((h&3)?p[(h&3)-1]:0)^((h&4)?(4^w):0)^t;}
int vmap(int v,array<int,3> p){int c[3]={1,3,9};int x=0;for(int i=0;i<3;i++)x+=coords[v][i]*c[p[i]-1];return x;}
using Local=array<pair<int,int>,4>;
set<Local> generateLocals(){
 vector<unsigned> w[2]={{1256749,1677414,1284437,1660211,1426100,1433900,2089412,1434080,2070835,1295564,1389362,1676402,1427636,1441688,1302936,1415468,1387820,1415576},{1485141,2044108,1992088,1222998,1557440,1519822,1047554,940634,1989028,2080828,1248498,2004328,2097149,1467801,1556541,1480041,436565,1519823,200462,2004630,2096130,2080830,1556543}};
 // The explicit witnesses suffice; no reliance on a profile search or optimality.
 // Keep all survivors of the tests, even if they do not lift.
 vector<vector<int>> shapes{{4,5,6},{4,5,24}};
 set<Local> locals;
 for(int k=0;k<2;k++){
  Case pure(shapes[k]),virt(shapes[k],true);
  pure.makeProfiles(w[k]);virt.makeProfiles(k==0?vector<unsigned>{50070,50090}:vector<unsigned>{});
  int all=0,pre=0,exc=0,surv=0,va=0,vpre=0,vexc=0,vs=0;
  for(int a=1;a<27;a++)for(int b=1;b<27;b++)for(int c=1;c<27;c++){
   if(perm3(a,b,c)!=2)continue;
   all++;
   int q=pure.check({a,b,c,0});
   if(q<0){pre++;continue;}if(q>0){exc++;continue;}surv++;
   for(int v=0;v<27;v++){
    if(perm3(a,b,v)!=2||perm3(a,c,v)!=2||perm3(b,c,v)!=2)continue;
    va++;int r=virt.check({a,b,c,v});if(r<0){vpre++;continue;}if(r>0){vexc++;continue;}vs++;
    array<int,4> h=k==0?array<int,4>{0,1,2,3}:array<int,4>{0,1,4,5};
    array<int,4> y{a,b,c,v};array<int,3> p{1,2,3};
    do{for(int w=0;w<4;w++)for(int t=0;t<8;t++){
     Local l;for(int j=0;j<4;j++)l[j]={hmap(h[j],p,w,t),vmap(y[j],p)};
     sort(l.begin(),l.begin()+3);locals.insert(l);
    }}while(next_permutation(p.begin(),p.end()));
   }
  }
  cout<<"LOCAL "<<k<<" "<<all<<" "<<pre<<" "<<exc<<" "<<surv<<" VIRTUAL "<<va<<" "<<vpre<<" "<<vexc<<" "<<vs<<"\n";
  if(k==0)assert(all==5760&&pre==3081&&exc==2612&&surv==67&&va==115&&vpre==10&&vexc==6&&vs==99);
  else assert(all==5760&&pre==2559&&exc==3161&&surv==40&&va==72&&vpre==4&&vexc==0&&vs==68);
 }
 assert(locals.size()==4056);cout<<"STATES "<<locals.size()<<"\n";
 return locals;
}
int main(){
 init();setup();for(int i=0;i<216;i++){gneg[i]=27*(i/27)+neg3[i%27];for(int j=0;j<216;j++)gadd[i][j]=27*((i/27)^(j/27))+sum(i%27,j%27);}
 C={0};for(int i=1;i<=3;i++){int n=C.size();for(int j=0;j<n;j++)C.push_back(gadd[C[j]][27*i+(i==1?1:i==2?3:9)]);}
 for(auto l:generateLocals()){
  State a{};for(int i=0;i<4;i++){a.h[i]=l[i].first;a.v[i]=l[i].second;a.T=sum(a.T,a.v[i]);}for(int i=0;i<3;i++)a.puremask|=1<<a.h[i];
  for(int m=0;m<16;m++){int x=0;for(int i=0;i<4;i++)if(m>>i&1)x=gadd[x][27*a.h[i]+a.v[i]];if(pc(m)&1)a.o.set(x);else a.e.set(x);}
  a.E=items(a.e);a.O=items(a.o);byT[a.T].push_back(a);
 }
 int totalcases=0;
 for(int x=1;x<27;x++)for(int y=x;y<27;y++)for(int z=y;z<27;z++)if(atom4(x,y,z)&&!byT[x].empty()&&!byT[y].empty()&&!byT[z].empty()){
  totalcases++;
  uint64_t pairs=0,even=0,odd=0,opps=0,trips=0,caps=0;
  for(auto a:byT[x])for(auto b:byT[y]){
   pairs++;if(opp(a,b))continue;
   Bits ca=mink(C,a.E);Bits na=neg(ca);if((na&b.e)!=Bits(1))continue;
   Bits be=neg(mink(items(ca),b.E));be.reset(0);be.reset(z);
   Bits bo=neg(mink(items(mink(C,a.O)),b.O));
   for(auto &c:byT[z]){
    if((be&c.e).any())continue;
    even++;
    if((bo&c.o).any())continue;
    odd++;
    if(opp(a,c)||opp(b,c))continue;
    opps++;
    if(badtrip({a,b,c}))continue;
    trips++;
    if(!purecap({a,b,c}))continue;
    caps++;
   }
  }
  cout<<"T "<<x<<" "<<y<<" "<<z<<" pairs "<<pairs<<" even "<<even<<" odd "<<odd<<" opp "<<opps<<" trip "<<trips<<" cap "<<caps<<"\n";
  assert(caps==0);
 }
 assert(totalcases==5);cout<<"PASS: no rank-three 3+3+3 pure-core configuration\n";
}
