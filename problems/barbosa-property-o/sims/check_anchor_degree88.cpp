// Exact certificates for anchor-degree-four classification and endpoint conflict.
// C++17; g++ -O3 -std=c++17 check_anchor_degree88.cpp -o check && ./check
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <vector>
using namespace std;
using T = array<int,3>; using A = array<int,4>; using Bits = vector<uint64_t>;
vector<T> choices(int n){
 vector<T> out;
 for(int a=0;a<n+1;a++)for(int b=a+1;b<n+2;b++)for(int c=b+1;c<n+3;c++){
  T s={a,b,c};int next=n;bool ok=true;
  for(int u:s)if(u>=n&&u!=next++)ok=false;
  if(ok&&s!=T{0,1,2})out.push_back(s);
 }return out;
}
int extend(T s,int n){return max(n,s[2]+1);}
vector<Bits> masks(int n,T s){int N=1<<n,W=(N+63)/64;vector<Bits>m(8,Bits(W));for(int x=0;x<N;x++){int p=0;for(int i=0;i<3;i++)p|=((x>>s[i])&1)<<i;m[p][x/64]|=1ull<<(x%64);}return m;}
void fwht(vector<int>&a){for(int w=1;w<(int)a.size();w*=2)for(int i=0;i<(int)a.size();i+=2*w)for(int j=0;j<w;j++){int u=a[i+j],v=a[i+j+w];a[i+j]=u+v;a[i+j+w]=u-v;}}
int pc(unsigned x){return __builtin_popcount(x);}
void anchor(bool endpoint){
 long long configs=0,cases=0,masspass=0,pass4=0,pass5=0;
 for(T C:choices(3))for(T D:choices(extend(C,3)))if(C!=D)for(T E:choices(extend(D,extend(C,3))))if(E!=C&&E!=D){
  int n=extend(E,extend(D,extend(C,3))),N=1<<n,W=(N+63)/64;
  auto cm=masks(n,C),dm=masks(n,D),em=masks(n,E),am=masks(n,{0,1,2});Bits A0(W),A1(W),h(W);
  for(int w=0;w<W;w++){A0[w]=am[0][w]|am[4][w]|am[6][w];A1[w]=am[7][w];if(endpoint)A0[w]|=am[7][w];else A1[w]|=am[6][w];}
  configs++;
  for(int p=0;p<8;p++)for(int q=0;q<8;q++)for(int r=0;r<8;r++){
   cases++;int count=0;for(int w=0;w<W;w++){h[w]=endpoint?A0[w]&(A1[w]|cm[p][w]|dm[q][w]|em[r][w]):(A0[w]|cm[p][w])&(A1[w]|dm[q][w]|em[r][w]);count+=__builtin_popcountll(h[w]);}
   int excess=count-3*N/8;if(excess<0)continue;masspass++;
   vector<int>v(N);for(int x=0;x<N;x++)v[x]=(h[x/64]>>(x%64))&1;auto coeff=v;fwht(coeff);
   if(excess<N/16){int eligible=0;bool bad=false;for(int s=1;s<N;s++){int k=pc(s),mag=abs(coeff[s]);if(k>4&&mag>excess){bad=true;break;}if(k==4){if(mag>=N/16-excess&&mag<=N/16+excess)eligible++;else if(mag>excess){bad=true;break;}}}if(bad||eligible<10)continue;}
   assert(excess==N/16);assert(n==4||(endpoint&&n==5));int c4=0,c5=0;
   for(int s=1;s<N;s++)if(pc(s)>=4&&coeff[s]){assert(abs(coeff[s])==N/16);if(pc(s)==4)c4++;else if(pc(s)==5)c5++;else assert(false);}
   assert(c4==1&&c5==n-4);
   if(n==4){pass4++;for(int b=1;b<N-1;b++)if((pc(b)%2?-1:1)*coeff[N-1]<0){auto G=v;G[b]++;int essential=0;for(int i=0;i<n;i++){bool yes=false;for(int x=0;x<N;x++)if(G[x]!=G[x^(1<<i)])yes=true;essential+=yes;}assert(essential>=3);}}
   else pass5++;
  }
 }
 assert(configs==6328&&cases==3239936);assert(masspass==(endpoint?11308:876));assert(pass4==(endpoint?24:4));assert(pass5==(endpoint?32:0));
 cout<<(endpoint?"endpoint":"internal")<<" configs="<<configs<<" assignments="<<cases<<" masspass="<<masspass<<" surviving n4="<<pass4<<" n5="<<pass5<<"\n";
}
int desc(A e,const vector<int>&r){int d=0;for(int i=1;i<4;i++)d+=r[e[i-1]]>r[e[i]];return d;}
vector<A> patterns(int n,int anchor,bool first){vector<A>out;for(int a=0;a<n;a++)if(a!=anchor)for(int b=0;b<n;b++)if(b!=anchor&&b!=a)for(int c=0;c<n;c++)if(c!=anchor&&c!=a&&c!=b){if(max({a,b,c})<4)continue;out.push_back(first?A{anchor,a,b,c}:A{a,b,c,anchor});}return out;}
void paircheck(){const int ns[]={5,30,210,1680,15120,151200},cs[]={252,1116,870,243,27,1},bs[]={3,19,164,1372,13607,138906};
 for(int n=5;n<=10;n++){vector<vector<int>>rr;vector<int>p(n);for(int i=0;i<n;i++)p[i]=i;do{vector<int>r(n);for(int i=0;i<n;i++)r[p[i]]=i;if(r[0]<r[1]&&r[1]<r[2]&&r[2]<r[3])rr.push_back(r);}while(next_permutation(p.begin(),p.end()));int N=rr.size(),W=(N+63)/64;map<A,Bits>cache;auto mask=[&](A e)->const Bits&{auto it=cache.find(e);if(it!=cache.end())return it->second;Bits b(W);for(int i=0;i<N;i++)if(desc(e,rr[i])>=2)b[i/64]|=1ull<<(i%64);return cache.emplace(e,move(b)).first->second;};int best=N,cases=0;
  for(A f:patterns(n,0,false)){int next=4;bool ok=true;for(int u:f)if(u>=4&&u!=next++)ok=false;if(!ok)continue;for(A g:patterns(n,3,true)){A sf=f,sg=g;sort(sf.begin(),sf.end());sort(sg.begin(),sg.end());if(sf==sg)continue;int next2=next;bool ok=true;for(int u:g)if(u>=next&&u!=next2++)ok=false;if(!ok||next2!=n)continue;cases++;const auto&F=mask(f);const auto&G=mask(g);int val=0;for(int w=0;w<W;w++)val+=__builtin_popcountll(F[w]|G[w]);best=min(best,val);}}
  assert(N==ns[n-5]&&cases==cs[n-5]&&best==bs[n-5]&&5*best>=3*N);
  if(n<=6){int b=N,num=0;for(int u=1;u<n;u++)if(u!=3)for(int w=1;w<n;w++)if(w!=3&&w!=u){int next=4;bool ok=true;for(int x:{u,w})if(x>=4&&x!=next++)ok=false;if(!ok||next!=n)continue;num++;const auto&M=mask(A{3,u,w,0});int v=0;for(auto x:M)v+=__builtin_popcountll(x);b=min(b,v);}assert(num>0&&5*b>=3*N);cout<<"same witness n="<<n<<" cases="<<num<<" min="<<b<<"/"<<N<<"\n";}
  cout<<"distinct witnesses n="<<n<<" cases="<<cases<<" min="<<best<<"/"<<N<<"\n";
 }
}
int main(){anchor(false);anchor(true);paircheck();cout<<"PASS\n";}
