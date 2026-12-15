// Independent five-row moment certificate over F_17.
// It enumerates row subsets, not the author's direction-by-direction placement grids.
// All arithmetic and support/normalization coverage are exact.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <functional>
#include <iostream>
#include <map>
#include <set>
#include <vector>
using namespace std;
constexpr int P=17;
int m(int x){x%=P;return x<0?x+P:x;}
int inv(int x){x=m(x);assert(x);for(int y=1;y<P;y++)if(x*y%P==1)return y;abort();}
int power(int x,int k){int a=1;while(k--)a=m(a*x);return a;}
int pop(int x){return __builtin_popcount((unsigned)x);}
int B(int n,int k){int x=1;for(int j=1;j<=k;j++)x=x*(n+1-j)/j;return x;}
using A5=array<int,5>;
struct Profile{A5 a,n,g;};
int derivative(const vector<int>& a,int v){int x=1;for(int w:a)if(w!=v)x=m(x*(v-w));return x;}
int lag(const A5 &a,int i,int v){int x=1;for(int j=0;j<5;j++)if(i!=j)x=m(x*(v-a[j])*inv(a[i]-a[j]));return x;}
Profile prof(A5 a,A5 n){vector<int> v(a.begin(),a.end());A5 g;for(int i=0;i<5;i++)g[i]=inv(derivative(v,a[i]));return {a,n,g};}
int rowmask(A5 a){int r=0;for(int x:a)r|=1<<x;return r;}
A5 frommask(int mask){A5 a{};int j=0;for(int x=0;x<P;x++)if(mask>>x&1)a[j++]=x;assert(j==5);return a;}
using Wkey=array<pair<int,int>,5>;
Wkey affinekey(const Profile &R){
 Wkey best;best.fill({17,17});
 for(int s=1;s<P;s++)for(int t=0;t<P;t++){
  Wkey w;for(int i=0;i<5;i++)w[i]={m(s*R.a[i]+t),R.n[i]};sort(w.begin(),w.end());best=min(best,w);
 }
 return best;
}
vector<Profile> rows0(){
 vector<Profile> out;set<Wkey> seen;int normalized=0;
 for(int mask=0;mask<(1<<17);mask++)if((mask&3)==3&&pop(mask)==5){
  A5 a=frommask(mask);Profile R=prof(a,{});
  for(int C=1;C<P;C++){
   int sum=0;for(int i=0;i<5;i++)sum+=R.n[i]=m(C*R.g[i]);
   if(sum!=17)continue;
   ++normalized;if(seen.insert(affinekey(R)).second)out.push_back(R);
  }
 }
 assert(normalized==220&&out.size()==16);return out;
}
// With e external virtual rows, all e+5 signed row weights have vanishing
// moments through e+3. The 1-dimensional kernel is C/G'(a).
vector<Profile> externalrows(vector<int> V,bool scale=false){
 int e=V.size(),vMask=0;for(int v:V)vMask|=1<<v;
 vector<Profile> out;
 for(int mask=0;mask<(1<<17);mask++)if(!(mask&vMask)&&pop(mask)==5){
  A5 a=frommask(mask);
  if(scale){bool canon=true;for(int s=1;s<P;s++){int w=0;for(int x:a)w|=1<<m(s*x);if(w<mask)canon=false;}if(!canon)continue;}
  vector<int> all=V;all.insert(all.end(),a.begin(),a.end());int C=m(-derivative(all,V[0]));
  bool ok=true;for(int v:V)if(m(C*inv(derivative(all,v)))!=16)ok=false;
  if(!ok)continue;
  A5 n;int sum=0;for(int i=0;i<5;i++)sum+=n[i]=m(C*inv(derivative(all,a[i])));
  if(sum==17+e)out.push_back(prof(a,n));
 }
 return out;
}
struct Row{int mask;array<int,7> M;};
vector<Row> table2[18][17],table3[18][17][17];
void make_tables(){
 for(int mask=1;mask<(1<<17)-1;mask++){
  Row R{mask,{}};R.M[0]=pop(mask);
  for(int x=0;x<P;x++)if(mask>>x&1)for(int j=1;j<=6;j++)R.M[j]=m(R.M[j]+power(x,j));
  if(R.M[1])continue;
  table2[R.M[0]][R.M[2]].push_back(R);
  table3[R.M[0]][R.M[2]][R.M[3]].push_back(R);
 }
}
using Pick=array<const Row*,5>;
using Choices=array<const vector<Row>*,5>;
bool available(const Choices &C){for(auto x:C)if(x->empty())return false;return true;}
template<typename F> void product(const Choices &C,Pick &r,int i,F &fn){
 if(i==5){fn(r);return;}
 for(const Row &v:*C[i]){r[i]=&v;product(C,r,i+1,fn);}
}
int good(const Profile &R,const Pick &b,const vector<int> &V){
 int g=0;
 for(int u=0;u<P;u++){
  int count[P]={};for(int i=0;i<5;i++)for(int x=0;x<P;x++)if(b[i]->mask>>x&1)count[m(x+u*R.a[i])]++;
  bool ok=true;for(int z=0;z<P;z++){
   int n=1;for(int v:V)n+=(z==m(u*v));if(count[z]!=n)ok=false;
  }
  g+=ok;
 }
 return g;
}
void one_two(){
 for(int e=1;e<=2;e++){
  vector<int> V=e==1?vector<int>{0}:vector<int>{1,16};
  auto profiles=externalrows(V,e==1);
  assert(profiles.size()==(e==1?11:6));
  uint64_t raw=0,leaves=0,viable=0;int maxgood=0;
  for(const Profile &R:profiles){
   uint64_t local=0;
   // e=1: m2=(D+Ey)/g'; e=2: m2=C/g', m3=(D+Ey)/g'.
   for(int C=0;C<(e==1?1:P);C++)for(int D=0;D<P;D++)for(int E=0;E<P;E++){
    Choices ch;
    for(int i=0;i<5;i++)if(e==1)ch[i]=&table2[R.n[i]][m((D+E*R.a[i])*R.g[i])];
    else ch[i]=&table3[R.n[i]][m(C*R.g[i])][m((D+E*R.a[i])*R.g[i])];
    if(!available(ch))continue;
    ++viable;Pick pp;
    auto fn=[&](const Pick &b){
     ++raw;int s=0,t=0,u=0;
     for(int i=0;i<5;i++){
      s+=b[i]->M[e+2];t+=R.a[i]*b[i]->M[e+2];u+=b[i]->M[e+3];
     }
     if(m(s)||m(t)||m(u))return;
     ++leaves;++local;int g=good(R,b,V);maxgood=max(maxgood,g);assert(g<e+4);
    };
    product(ch,pp,0,fn);
   }
   if(local){cout<<"e="<<e<<" rows";for(int a:R.a)cout<<" "<<a;cout<<" moment-leaves="<<local<<"\n";}
  }
  cout<<"PASS e="<<e<<" profiles="<<profiles.size()<<" moment-parameter-fibres="<<viable<<" raw="<<raw<<" moment-leaves="<<leaves<<" max-good="<<maxgood<<"\n";
  if(e==2)assert(leaves==16&&maxgood==5);
 }
}
void three(){
 int count=0;for(int c=2;c<P;c++)for(auto R:externalrows({0,1,c})){
  ++count;bool low=false,badSingleton=false;
  for(int i=0;i<5;i++){
   if(R.n[i]==2||R.n[i]==3)low=true;
   // Noncollinear virtual triple (0,0),(0,1),(1,c):
   // row first and second x-moments are both L_i(c).
   int L=lag(R.a,i,c);if(R.n[i]==1&&m(L*L-L)!=0)badSingleton=true;
  }
  // Collinear: zero first and second x-moments, impossible for a
  // distinct 2- or 3-subset (-3 is a nonsquare in F_17).
  assert(low&&badSingleton);
 }
 for(int z=0;z<P;z++)assert(m(z*z+3)!=0);
 assert(count==18);cout<<"PASS e=3 all "<<count<<" row profiles rejected in both collinear/noncollinear cases by row moments\n";
}
// e=0 local census. A direction is uniform (-1), inadmissible (-2), or
// exceptional with q=tau^4 in {0,4,13,16}.
int kind(const int count[P]){
 vector<int> neg,pos;bool all=true;int five=-1;
 for(int z=0;z<P;z++){
  if(count[z]!=1)all=false;
  if(count[z]==0)neg.push_back(z);
  else if(count[z]==2)pos.push_back(z);
  else if(count[z]==5){if(five>=0)return -2;five=z;}
  else if(count[z]!=1)return -2;
 }
 if(all)return -1;
 if(neg.size()!=4)return -2;
 int center=0;for(int z:neg)center+=z;center=m(center*inv(4));
 int w=power(m(neg[0]-center),4);if(!w)return -2;
 for(int z:neg)if(power(m(z-center),4)!=w)return -2;
 if(five>=0)return pos.empty()&&five==center?0:-2;
 if(pos.size()!=4)return -2;
 int q=m(power(m(pos[0]-center),4)*inv(w));
 if(q!=4&&q!=13&&q!=16)return -2;
 for(int z:pos)if(power(m(z-center),4)!=m(q*w))return -2;
 return q;
}
int direction(int a,int b,int d,int s,int t){assert(b!=d);return m(s*(d-a)*inv(t*(b-d)));}
int mix4(const array<int,5>& M,int j,int a,int b,int s,int t){
 int ans=0;for(int i=0;i<=4-j;i++)for(int k=0;k<=j;k++)
  ans=m(ans+B(4-j,i)*B(j,k)*power(a,i)*power(b,k)*M[i+k]);
 return m(ans*power(s,4-j)*power(t,j));
}
using Key=array<int,9>; // 5 mixed moments, marks of infinity and 1, fourth direction and mark
map<Key,int> types[4];
int qs[4]={0,4,13,16};
int uniformRows[P]={};
uint64_t raw0=0,moment0=0,uniformSets=0,heavySets[4]={},marked[4]={};
void classify(const Profile &R,const Pick &b){
 int K[P],counts[P][P]={};array<int,5> M{};
 for(int i=0;i<5;i++)for(int x=0;x<P;x++)if(b[i]->mask>>x&1){
  for(int u=0;u<P;u++)counts[u][m(x+u*R.a[i])]++;
  for(int j=0;j<=4;j++)M[j]=m(M[j]+power(x,4-j)*power(R.a[i],j));
 }
 vector<int> U;for(int u=0;u<P;u++){K[u]=kind(counts[u]);if(K[u]==-1)U.push_back(u);}
 if(U.size()>=4){
  ++uniformSets;
  // All ordered quartets, not canonical representatives: the first three
  // directions are sent to 0,infinity,1. The row direction is -s/t.
  for(int a:U)for(int c:U)if(c!=a)for(int d:U)if(d!=a&&d!=c)for(int h:U)if(h!=a&&h!=c&&h!=d){
   int t=m((d-a)*inv(c-d)),v=direction(a,c,h,1,t),rho=m(-inv(t));
   assert(v!=0&&v!=1&&rho!=0&&rho!=1&&rho!=v);
   uniformRows[v]|=1<<rho;
  }
 }
 for(int j=0;j<4;j++){
  int q=qs[j];vector<int> G,H;
  for(int u=0;u<P;u++){if(K[u]==-1||K[u]==q)G.push_back(u);if(K[u]==q)H.push_back(u);}
  if(G.size()<4||H.empty())continue;
  ++heavySets[j];
  for(int a:H)for(int b1:G)if(b1!=a)for(int c:G)if(c!=a&&c!=b1)for(int d:G)if(d!=a&&d!=b1&&d!=c){
   // Fix any heavy coordinate X=s(x+a*y) with R(X)=4, second
   // coordinate Y=t(x+b1*y), and third high direction X+Y.
   for(int s=1;s<P;s++){
    if(m(mix4(M,0,a,b1,s,1)*inv(q-1))!=4)continue;
    int t=m(s*(c-a)*inv(b1-c)),v=direction(a,b1,d,s,t),rho=m(-s*inv(t));
    assert(v!=0&&v!=1&&rho!=0&&rho!=1&&rho!=v);
    Key key{};for(int k=0;k<=4;k++)key[k]=m(mix4(M,k,a,b1,s,t)*inv(q-1));
    key[5]=(K[b1]==q);key[6]=(K[c]==q);key[7]=v;key[8]=(K[d]==q);
    ++marked[j];types[j][key]|=1<<rho;
   }
  }
 }
}
void zero(){
 for(auto R:rows0()){
  // m1=0 by translation/shear, m2=quadratic(y)/g', sum m3=0.
  for(int C=0;C<P;C++)for(int D=0;D<P;D++)for(int E=0;E<P;E++){
   Choices ch;for(int i=0;i<5;i++)ch[i]=&table2[R.n[i]][m((C+D*R.a[i]+E*R.a[i]*R.a[i])*R.g[i])];
   if(!available(ch))continue;
   Pick pp;auto fn=[&](const Pick &b){
    ++raw0;int s=0;for(int i=0;i<5;i++)s+=b[i]->M[3];if(m(s))return;
    ++moment0;classify(R,b);
   };product(ch,pp,0,fn);
  }
 }
 int maxUniform=0;
 for(int d=2;d<P;d++){int n=pop(uniformRows[d]);maxUniform=max(maxUniform,n);cout<<"uniform c="<<d<<" rows="<<n<<"\n";}
 assert(maxUniform<=6&&uniformSets>0);
 uint64_t common=0;int maxq4=0;
 for(auto &[key,mask]:types[0])if(types[1].count(key)&&types[2].count(key)&&types[3].count(key)){
  ++common;int n=pop(types[1][key]);maxq4=max(maxq4,n);
  assert(n<=1);
 }
 cout<<"PASS e=0 raw="<<raw0<<" moment-leaves="<<moment0<<" uniform-sets="<<uniformSets<<" max-uniform-row-dirs="<<maxUniform<<"\n";
 for(int j=0;j<4;j++)cout<<"q="<<qs[j]<<" sets="<<heavySets[j]<<" marked="<<marked[j]<<" keys="<<types[j].size()<<"\n";
 cout<<"PASS quartic common ordered keys="<<common<<" max-q4-row-directions="<<maxq4<<"\n";
 assert(common>0&&maxq4==1);
}
int main(){make_tables();three();one_two();zero();}
