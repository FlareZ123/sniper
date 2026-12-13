// Complete census of normalized (overload, outside-exact-two) rectangle patterns.
// A_b and B_d are transpose incidence masks, with every ordinary label missing
// its own row and exactly two other rows; special label misses two rows.
#include <array>
#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <unordered_set>
#include <fstream>
#include <utility>
#include <numeric>
#include <set>
#include <cstring>
using namespace std;
int pc[256],pw[8],base3[256],at2[6561],need[6561][8];
int rowmask[7],lim=16,dlim=7;
long long systems=0,prepass=0,dp_pass=0,nodes=0,histories=0;
unsigned long long hist[50][8][17][3]={};
using Pat=pair<uint64_t,uint64_t>;
struct PH {size_t operator()(const Pat&p)const{return p.first*0x9e3779b97f4a7c15ull ^ p.second*0xc2b2ae3d27d4eb4full;}};
unordered_set<Pat,PH> used[3];
using Rule=array<uint8_t,16>;
struct RH {size_t operator()(const Rule&a)const{uint64_t x,y;memcpy(&x,a.data(),8);memcpy(&y,a.data()+8,8);return PH{}({x,y});}};
unordered_set<Rule,RH> raw[3];
long long matches[3]={};
struct Perm{array<int,8> p;array<int,128> bits;array<int,49> cell;};
vector<Perm> perms[3];
void init_used(const char*path){
 for(int t=0;t<3;t++){array<int,8> p;iota(p.begin(),p.end(),0);int sz[]={3+t,2-t,2-t,t},cat[8],n=0;for(int j=0;j<4;j++)for(int k=0;k<sz[j];k++)cat[n++]=j;cat[7]=4;
 do{bool ok=true;for(int a=0;a<8;a++)if(cat[a]!=cat[p[a]])ok=false;if(!ok)continue;Perm q;q.p=p;for(int b=0;b<128;b++){int v=0;for(int a=0;a<7;a++)if(b>>a&1)v|=1<<p[a];q.bits[b]=v;}for(int a=0;a<7;a++)for(int b=0;b<7;b++)q.cell[7*a+b]=7*p[a]+p[b];perms[t].push_back(q);}while(next_permutation(p.begin(),p.begin()+7));}
 ifstream in(path);if(!in)abort();int t;uint64_t a,b;while(in>>t>>a>>b){for(auto&p:perms[t]){uint64_t x=0,y=0;for(uint64_t u=a;u;u&=u-1)x|=1ull<<p.cell[__builtin_ctzll(u)];for(uint64_t u=b;u;u&=u-1)y|=1ull<<p.cell[__builtin_ctzll(u)];used[t].insert({x,y});}}
 for(int t=0;t<3;t++)cerr<<"USED "<<t<<" "<<used[t].size()<<endl;
}
int pm[128][49],ts[128];
int rowmin(int r,int e){for(int k=0;k<=7;k++)if(4*r+e<=14+max(0,r-2)*k-max(0,k-(7-r+e)))return k;abort();}
struct Option{int b,omit,k,e,d,c;};
vector<Option> ops[7];
int dp[8][15][3][8]; // min total overload with remaining ordinary/special quotas and diag allowance
int memo[8][6561][8]; // max remaining total budget already rejected
int witness[7];
bool process(){
 ++systems;
 int costs[256]={};
 for(int b=0;b<256;b++)for(int x:rowmask)costs[b]+=(pc[b&x]>=3);
 int mini[7][7][2][2];int lb=0,lb_off=0;
 for(int d=0;d<7;d++){
  for(auto &a:mini[d])for(auto &b:a)fill(begin(b),end(b),99);
  ops[d].clear();int mn=99,mo=99;
  for(int b=0;b<256;b++)if(!(b&(1<<d))){int c=costs[b],v=dlim==7?0:(pc[b&rowmask[d]]>=3),omit=(255^(1<<d))^b,k=pc[omit&127],e=omit>>7;
   if(v>dlim||c>lim||k>14||e>2)continue;
   mn=min(mn,c);mo=min(mo,c-v);mini[d][k][e][v]=min(mini[d][k][e][v],c);
   ops[d].push_back({b,omit,k,e,v,c});
  }
  lb+=mn;lb_off+=mo;
 }
 if(lb>lim||(dlim!=7&&lb_off+1>lim))return false;prepass++;
 for(auto &a:dp)for(auto &b:a)for(auto &c:b)fill(begin(c),end(c),99);
 for(int v=0;v<=(dlim==7?0:dlim);v++)dp[7][0][0][v]=0;
 for(int d=6;d>=0;d--)for(int k=0;k<=14;k++)for(int e=0;e<=2;e++)for(int v=0;v<=(dlim==7?0:dlim);v++){
  int z=99;for(int a=0;a<=min(k,6);a++)for(int b=0;b<=min(e,1);b++)for(int h=0;h<=min(v,1);h++)z=min(z,mini[d][a][b][h]+dp[d+1][k-a][e-b][v-h]);dp[d][k][e][v]=z;
 }
 if(dp[0][14][2][dlim==7?0:dlim]>lim)return false;dp_pass++;
 for(int d=0;d<7;d++)sort(ops[d].begin(),ops[d].end(),[](const Option&a,const Option&b){return a.c<b.c;});
 for(auto &a:memo)for(auto &b:a)fill(begin(b),end(b),-1);
 auto dfs=[&](auto&&self,int d,int state,int k,int e,int v,int budget)->bool{
  if(d==7){
   if(state!=6560)return false;
   int m=0,diag=0,O=0,t=0;uint64_t mask=0,exact2=0;
   int mc=0;for(int j=0;j<7;j++)if(witness[j]&128)mc|=1<<j;
   const int *p=pm[mc];int tt=ts[mc];
   for(int i=0;i<7;i++)for(int j=0;j<7;j++){int n=pc[rowmask[i]&witness[j]];m+=n>=3;if(n>=3)mask|=uint64_t(1)<<p[7*i+j];else if(n==2&&!(i>=2&&(mc>>j&1)))exact2|=uint64_t(1)<<p[7*i+j];if(i==j){diag+=n>=3;O+=n;t+=((rowmask[i]&witness[j])>>7)&1;}}
   O-=17;t-=3;
   if(m>lim||diag>dlim||diag<1||O<0||O>16||t<0||t>2)abort();
   hist[m][diag][O][t]++;histories++;if(t!=tt)abort();if(used[t].count({mask,exact2})){
    matches[t]++;Rule z{};int pp[8];for(int c=0;c<7;c++)pp[c]=p[7*c]/7;pp[7]=7;
    for(int c=0;c<8;c++)for(int b=0;b<7;b++)if(c!=b){if(!(rowmask[b]>>c&1))z[pp[c]]|=1<<pp[b];if(!(witness[b]>>c&1))z[8+pp[c]]|=1<<pp[b];}
    for(int c=0;c<8;c++){if(pc[z[c]]!=2||pc[z[8+c]]!=2)abort();}raw[t].insert(z);
   }
   return true;
  }
  if(dp[d][k][e][v]>budget)return false;
  if(memo[d][state][v]>=budget)return false;
  nodes++;bool ok=false;
  int forced=0;for(int c=0;c<8;c++){int n=need[state][c],eligible=7-d-(c<7&&c>=d);if(n>eligible)return false;if(n&&n==eligible&&c!=d)forced|=1<<c;}
  for(auto o:ops[d]){if(o.c>budget)break;if(o.d>v||o.k>k||o.e>e||(o.omit&at2[state])||(o.omit&forced)!=forced||dp[d+1][k-o.k][e-o.e][v-o.d]>budget-o.c)continue;witness[d]=o.b;if(self(self,d+1,state+base3[o.omit],k-o.k,e-o.e,v-o.d,budget-o.c))ok=true;}
  // Memoize only rejected states: successful histories must all be counted.
  if(!ok)memo[d][state][v]=budget;return ok;
 };
 dfs(dfs,0,0,14,2,dlim==7?0:dlim,lim);
 return false;
}
int main(int argc,char**argv){lim=argc>1?atoi(argv[1]):16;dlim=argc>2?atoi(argv[2]):7;int first=argc>3?atoi(argv[3]):0,last=argc>4?atoi(argv[4]):1000000;if(lim<14||lim>16||dlim<1||dlim>7||first<0||last<first)return 2;pw[0]=1;for(int i=1;i<8;i++)pw[i]=3*pw[i-1];for(int b=0;b<256;b++){pc[b]=__builtin_popcount(b);for(int i=0;i<8;i++)if(b>>i&1)base3[b]+=pw[i];}for(int s=0;s<6561;s++)for(int i=0;i<8;i++){need[s][i]=2-(s/pw[i])%3;if(!need[s][i])at2[s]|=1<<i;}
 for(int mc=0;mc<128;mc++)if(pc[mc]==5){int pp[7],k=0;for(int cat=0;cat<4;cat++)for(int a=0;a<7;a++)if((a>=2?0:2)+(mc>>a&1?0:1)==cat)pp[a]=k++;for(int i=0;i<7;i++)for(int j=0;j<7;j++)pm[mc][7*i+j]=7*pp[i]+pp[j];ts[mc]=pc[124&mc]-3;}
 init_used(argc>5?argv[5]:"used_patterns.txt");
 array<int,7> r{};vector<array<int,7>> ps;auto gen=[&](auto&&self,int i,int sum,int lb)->void{if(i==7){if(sum==33&&lb<=lim)ps.push_back(r);return;}int e=i>=2,lo=i==0||i==2?e:r[i-1];for(int a=lo;a<=6+e;a++){int t=rowmin(a,e);if(sum+a>33||lb+t>lim)continue;r[i]=a;self(self,i+1,sum+a,lb+t);}};gen(gen,0,0,0);cout<<"PROFILES "<<ps.size()<<endl;
 for(int idx=first;idx<min(last,(int)ps.size());idx++){
  auto p=ps[idx];vector<int> opt[7];for(int i=0;i<7;i++)for(int b=0;b<128;b++)if(!(b>>i&1)&&pc[b]==6-p[i]+(i>=2))opt[i].push_back(b);array<int,7> order{0,1,2,3,4,5,6};sort(order.begin(),order.end(),[&](int a,int b){return opt[a].size()<opt[b].size();});
  // special missing is fixed (two rows), so initialize its digit to two.
  auto rec2=[&](auto&&self,int i,int state)->bool{if(i==7)return state==6560&&process();int d=order[i];for(int b:opt[d]){if(b&at2[state])continue;rowmask[d]=(127^(1<<d)^b)|(d>=2?128:0);if(self(self,i+1,state+base3[b]))return true;}return false;};
  rec2(rec2,0,2*pw[7]);
  cout<<"PROFILE "<<idx<<" systems "<<systems<<" prepass "<<prepass<<" dp "<<dp_pass<<" nodes "<<nodes<<" histories "<<histories<<endl;
 }
 cout<<"NO WITNESS range "<<first<<" "<<min(last,(int)ps.size())<<" systems "<<systems<<" prepass "<<prepass<<" dp "<<dp_pass<<" nodes "<<nodes<<" histories "<<histories<<endl;
 for(int m=0;m<=lim;m++)for(int d=1;d<=dlim;d++)for(int o=0;o<=16;o++)for(int t=0;t<=2;t++)if(hist[m][d][o][t])cout<<"HIST "<<m<<" "<<d<<" "<<o<<" "<<t<<" "<<hist[m][d][o][t]<<"\n";
 for(int t=0;t<3;t++){
  cerr<<"RAW "<<t<<" matches "<<matches[t]<<" unique "<<raw[t].size()<<endl;set<Rule> can;
  for(const Rule&a:raw[t]){Rule best=a;for(auto&p:perms[t]){Rule z;for(int c=0;c<8;c++){z[p.p[c]]=p.bits[a[c]];z[8+p.p[c]]=p.bits[a[8+c]];}if(z<best)best=z;}can.insert(best);}
  cout<<"TOTAL "<<t<<" rule classes "<<can.size()<<"\n";for(auto&a:can){cout<<"RULE "<<t;for(int x:a)cout<<" "<<x;cout<<"\n";}
 }
}
