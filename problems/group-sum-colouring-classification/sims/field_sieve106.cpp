// Exact prime-field character-palette sieve for group-sum detection.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
using I=int64_t;
I pw(I x,I n,I m){x=(x%m+m)%m;I a=1;while(n){if(n&1)a=a*x%m;x=x*x%m;n>>=1;}return a;}
I ipow(I a,int b){I r=1;while(b--)r*=a;return r;}
bool prime(int x){if(x<2)return false;for(int d=2;d<=x/d;++d)if(x%d==0)return false;return true;}
// Finite differences: (u-1)! S(s,u)=u^{-1} sum_v (-1)^(u-v) C(u,v) v^s.
I constant(I s,int j,int p,int a){
 assert(s>=1);I mod=ipow(p,a);int U=p*a;vector<I> D(U+1);
 for(int i=0;i<=U;++i)D[i]=pw(i,s,mod);
 I ans=0;
 for(int u=1;u<=U;++u){for(int i=0;i<=U-u;++i)D[i]=(D[i+1]-D[i]+mod)%mod;
  if(u%p){I t=D[0]*pw(u,(p-1)*ipow(p,a-1)-1,mod)%mod*pw(-u,s+j,mod)%mod;
   ans=(ans+((u&1)?t:mod-t))%mod;}}
 return ans;
}
vector<int> const_roots(int j,int p,int k){int a=2*k,M=(p-1)*ipow(p,a-1);vector<int> roots;
 for(int s=1;s<a;++s)assert(constant(s,j,p,a)!=0);
 for(int s=a;s<a+M;++s)if(!constant(s,j,p,a))roots.push_back(s%M);
 sort(roots.begin(),roots.end());return roots;}
int root_of_order(int j,int l){assert(prime(l)&&(l-1)%j==0);for(int g=2;g<l;++g){if(pw(g,j,l)!=1)continue;bool good=true;for(int d=1;d<j;++d)if(j%d==0&&pw(g,d,l)==1)good=false;if(good)return g;}assert(false);return 0;}
// D_q(a,b) is the group-ring coefficient of X^aY^b in P^q.
// Signed palette P=prod_{i=0}^{j-1}(-1+X^{g^i}+Y^{g^{-i}}).
map<int,vector<int>> palette_rows(int j,int l,const set<int>& hvals){
 int g=root_of_order(j,l);map<int,int> want;map<int,vector<int>> out;
 for(int h:hvals){int z=h%l;int q=z*pw(j,l-2,l)%l;want[q]=z;}
 if(want.count(0)){vector<int> row(l-1);for(int s=1;s<l;++s)row[s%(l-1)]=constant(s,j,l,1);out[0]=row;}
 vector<int> D(l*l),E(l*l);D[0]=1;vector<int> a(j),b(j),bj(l);
 for(int i=0;i<j;++i){a[i]=pw(g,i,l);b[i]=pw(g,(j-i)%j,l);}
 for(int i=0;i<l;++i)bj[i]=pw(i,j,l);
 for(int q=1;q<=want.rbegin()->first;++q){
  for(int z=0;z<j;++z){int x=a[z],y=b[z];
   for(int i=0;i<l;++i){const int* same=&D[i*l];const int* src=&D[((i-x+l)%l)*l];int* dst=&E[i*l];
    // each raw signed value lies between -(l-1) and 2(l-1).
    for(int t=0;t<y;++t){int v=src[t]+same[t+l-y]-same[t];if(v<0)v+=l;if(v>=l)v-=l;dst[t]=v;}
    for(int t=y;t<l;++t){int v=src[t]+same[t-y]-same[t];if(v<0)v+=l;if(v>=l)v-=l;dst[t]=v;}}
   D.swap(E);}
  if(!want.count(q))continue;
  vector<I> c(l);for(int x=1;x<l;++x)for(int y=1;y<l;++y)c[x*y%l]+=I(D[x*l+y])*bj[y];
  for(I& x:c)x%=l;
  vector<int> row(l-1),powers(l,1);int h=want[q];I inv=pw(h,l-2,l);
  for(int s=1;s<l;++s){I sum=0;for(int x=1;x<l;++x){powers[x]=I(powers[x])*x%l;sum+=c[x]*powers[x];}row[s%(l-1)]=sum%l*inv%l;}
  out[h]=move(row);
 }
 return out;
}
// Independent partition recurrence, with factorial normalization in F_l.
// P[a,b] sums all valid partitions with z per block; Q=P/(a!b!).
// For a>0, Q[a,b] = (z/a) sum_{u,v>=1,u-v=0 mod j}
// u*c(u,v)/(u!v!) Q[a-u,b-v]. Returns R=P/z.
vector<int> partition_poly(int S,int T,int j,int l){
 assert(S>0&&T>0&&S<l&&T<l&&(S-T)%j==0);
 if(S>T)swap(S,T);
 vector<I> fact(T+1,1),invfact(T+1,1),inv(S+1);
 for(int i=1;i<=T;++i)fact[i]=fact[i-1]*i%l;
 invfact[T]=pw(fact[T],l-2,l);for(int i=T;i>0;--i)invfact[i-1]=invfact[i]*i%l;
 for(int i=1;i<=S;++i)inv[i]=fact[i-1]*invfact[i]%l;
 vector<vector<int>> power(S+1,vector<int>(T+1,1)),W(S+1,vector<int>(T+1));
 for(int u=1;u<=S;++u)for(int b=1;b<=T;++b)power[u][b]=I(power[u][b-1])*(l-u)%l;
 vector<int> stir(S+1);stir[0]=1;
 for(int a=1;a<=S;++a){
  for(int u=a;u>=1;--u)stir[u]=(stir[u-1]+I(u)*stir[u])%l;stir[0]=0;
  vector<I> coeff(a+1);for(int u=1;u<=a;++u)coeff[u]=fact[u-1]*stir[u]%l*((u&1)?1:l-1)%l;
  for(int b=(a-1)%j+1;b<=T;b+=j){I c=0;for(int u=1;u<=a;++u)c+=coeff[u]*power[u][b];W[a][b]=c%l*a%l*invfact[a]%l*invfact[b]%l;}
 }
 vector<vector<vector<int>>> Q(S+1,vector<vector<int>>(T+1));Q[0][0]={1};
 for(int a=1;a<=S;++a)for(int b=(a-1)%j+1;b<=T;b+=j){
  vector<I> acc(min(a,b)+1);
  for(int u=1;u<=a;++u)for(int v=(u-1)%j+1;v<=b;v+=j){int w=W[u][v];if(!w)continue;const auto& rem=Q[a-u][b-v];for(size_t k=0;k<rem.size();++k)acc[k+1]+=I(w)*rem[k];}
  auto& v=Q[a][b];v.resize(acc.size());for(size_t k=0;k<v.size();++k)v[k]=acc[k]%l*inv[a]%l;
 }
 auto f=Q[S][T];f.erase(f.begin());for(int& x:f)x=I(x)*fact[S]%l*fact[T]%l;return f;
}
int eval(const vector<int>& f,int z,int l){I v=0;for(auto i=f.rbegin();i!=f.rend();++i)v=(v*z+*i)%l;return v;}
// A class r modulo M is eliminated if all compatible s residues modulo l-1 are nonzero.
bool safe(const vector<int>& row,int r,int M){int L=row.size(),g=gcd(M,L);for(int s=r%g;s<L;s+=g)if(row[s]==0)return false;return true;}
vector<int> prime_list(int j){
 switch(j){case 7:return {43,29,71,113,127,211};case 11:return {23,67,89,199};case 13:return {53,79,131,157};case 17:return {137,103,239,409};case 19:return {191,229,419};case 23:return {47,139,277};case 29:return {59,233,349};case 31:return {311,373,683};case 49:return {197,491,883};default:break;}
 vector<int> v;for(int k=2;v.size()<3&&k<100;k+=2)if(prime(j*k+1))v.push_back(j*k+1);return v;
}
int main(int argc,char**argv){
 int H=argc>1?stoi(argv[1]):10000;
 // Independent coefficient recurrence versus finite-field moment rows.
 int comparisons=0;
 for(auto [j,l]:vector<pair<int,int>>{{2,3},{3,7},{4,5},{5,11},{7,29},{9,19},{11,23}}){
  set<int> all;for(int z=0;z<l;++z)all.insert(z);auto table=palette_rows(j,l,all);
  for(int s=1;s<=9;++s){int a=(s-1)%(l-1)+1,b=(s+j-1)%(l-1)+1;auto f=partition_poly(a,b,j,l);
   for(int z=0;z<l;++z){assert(eval(f,z,l)==table[z][s%(l-1)]);++comparisons;}}
 }
 assert(comparisons==873);
 const vector<int> f5={14,13,19,3,18,17,25,27,24};
 const vector<int> f25={210,81,241,81,24,41,109,192,37,250,191,195,109,55,136,239,143,60,151,112,67,72,214,228,112,96,169,86,78,131,70,137,167,79,245,42,203,177,148};
 const vector<int> f7={0,2,12,0,12,40};
 assert(partition_poly(9,14,5,31)==f5);assert(partition_poly(39,64,25,251)==f25);assert(partition_poly(41,6,7,43)==f7);
 for(int z=0;z<31;++z)assert(eval(f5,z,31)!=0);for(int z=0;z<251;++z)assert(eval(f25,z,251)!=0);
 for(int z=1;z<43;++z)assert(eval(f7,z,43)!=0);
 cout<<"independent partition recurrence: "<<comparisons<<" row comparisons and 3 pinned polynomials PASS\n"<<flush;
 // All sizes, arbitrary h for j=5 and j=25.
 auto r5=const_roots(5,5,1),r25=const_roots(25,5,2);assert(r5==vector<int>{19});assert(r25==vector<int>{39});
 set<int> all31,all251;for(int z=0;z<31;++z)all31.insert(z);for(int z=0;z<251;++z)all251.insert(z);
 auto t31=palette_rows(5,31,all31),t251=palette_rows(25,251,all251);
 for(auto& [h,row]:t31)assert(row[9]!=0);for(auto& [h,row]:t251)assert(row[39]!=0);
 cout<<"all-size rootless j=5 (mod31) and j=25 (mod251) PASS\n"<<flush;
 int total=0,uncovered=0;
 for(int p=5;p<=H/p;p+=2)if(prime(p))for(int j=p,k=1;j<=H/j;j*=p,++k){
  if(j==5||j==25)continue;
  int M=(p-1)*ipow(p,2*k-1);auto roots=const_roots(j,p,k);
  // j=7 Mersenne parity: r=14,28 are positive remainder 7, popcount 3.
  if(j==7){assert(roots==vector<int>({14,28,41}));roots={41};}
  set<pair<int,int>> active;
  for(int h=j*j;h<=H;h+=2*j*j)for(int r:roots)active.insert({h,r});
  int start=active.size();total+=start;cout<<"j="<<j<<" period="<<M<<" roots="<<roots.size()<<" initial="<<start<<flush;
  for(int l:prime_list(j)){
   if(active.empty())break;if(!prime(l)||(l-1)%j)continue;
   set<int> hv;for(auto [h,r]:active)hv.insert(h);
   auto table=palette_rows(j,l,hv);
   for(auto it=active.begin();it!=active.end();){auto [h,r]=*it;if(safe(table[h%l],r,M))it=active.erase(it);else ++it;}
   cout<<" mod"<<l<<":"<<active.size()<<flush;
  }
  cout<<"\n"<<flush;
  for(auto [h,r]:active)cout<<" REMAIN "<<j<<" "<<h<<" "<<r<<"\n";
  uncovered+=active.size();
  if(j>H/p)break;
 }
 cout<<"total initial classes="<<total<<" uncovered="<<uncovered<<" H="<<H<<"\n";
 return uncovered!=0;
}
