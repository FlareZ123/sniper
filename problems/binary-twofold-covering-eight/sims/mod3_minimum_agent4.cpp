// C++20 exact checker for the minimum signed mod-3 radius-two syndrome in Q8.
// g++ -std=c++20 -O3 mod3_minimum_agent4.cpp -o check && ./check
// No NDEBUG; unsigned __int128 is used only for 128-bit masks and binomial products.
#include <array>
#include <vector>
#include <cstdint>
#include <algorithm>
#include <unordered_set>
#include <iostream>
#include <bit>
#include <cassert>
#include <chrono>
using namespace std;
using U=__uint128_t;
uint64_t canon(const vector<int>& P){int n=P.size();array<array<int,8>,8>d{};array<int,8> sig{};for(int i=0;i<n;++i){array<int,9>h{};for(int j=0;j<n;++j){d[i][j]=popcount((unsigned)(P[i]^P[j]));h[d[i][j]]++;}for(int k=0;k<=8;k+=2)sig[i]=sig[i]*9+h[k];}
 // choose minimal invariant root signature (any total order)
 int ms=*min_element(sig.begin(),sig.begin()+n);uint64_t best=~0ULL;
 for(int r=0;r<n;++r)if(sig[r]==ms){array<pair<int,int>,7> L{};int m=0;for(int i=0;i<n;++i)if(i!=r)L[m++]={d[r][i]*100000+sig[i],i};sort(L.begin(),L.begin()+m);
  // enumerate all row orderings within equal signatures only
  array<int,7>order{};for(int i=0;i<m;++i)order[i]=L[i].second;
  vector<pair<int,int>>groups;for(int i=0;i<m;){int j=i+1;while(j<m&&L[j].first==L[i].first)j++;groups.push_back({i,j});i=j;}
  auto go=[&](auto&&self,int g)->void{if(g==(int)groups.size()){array<unsigned char,8>col{};for(int i=0;i<m;++i){int v=P[order[i]]^P[r];for(int j=0;j<8;++j)col[j]|=((v>>j)&1)<<i;}sort(col.begin(),col.end());uint64_t z=0;for(int v:col)z=(z<<8)|v;best=min(best,z);return;}auto [a,b]=groups[g];sort(order.begin()+a,order.begin()+b);do{self(self,g+1);}while(next_permutation(order.begin()+a,order.begin()+b));};go(go,0);
 }
 return best;
}
vector<int> decode(uint64_t x,int n){array<int,8>col{};for(int j=7;j>=0;--j){col[j]=x&255;x>>=8;}vector<int>P(n);for(int i=1;i<n;++i)for(int j=0;j<8;++j)P[i]|=((col[j]>>(i-1))&1)<<j;return P;}
int fact[9]={1,1,2,6,24,120,720,5040,40320};
uint64_t choose(int n,int k){__uint128_t v=1;for(int j=1;j<=k;j++)v=v*(n-j+1)/j;return v;}
int stabilizer(const vector<int>& P){int n=P.size();array<array<int,8>,8>d{};for(int i=0;i<n;++i)for(int j=0;j<n;++j)d[i][j]=popcount((unsigned)(P[i]^P[j]));array<int,8>col{};for(int j=0;j<8;j++)for(int i=0;i<n;i++)col[j]|=((P[i]>>j)&1)<<i;sort(col.begin(),col.end());int mult=1;for(int j=0;j<8;){int k=j+1;while(k<8&&col[k]==col[j])k++;mult*=fact[k-j];j=k;}
 int ans=0;array<int,8>f{};auto go=[&](auto&&self,int i,int used)->void{if(i==n){array<int,8>target{};for(int j=0;j<8;j++)for(int t=0;t<n;t++)target[j]|=(((P[f[t]]^P[f[0]])>>j)&1)<<t;sort(target.begin(),target.end());if(col==target)ans+=mult;return;}for(int j=0;j<n;j++)if(!(used>>j&1)){bool ok=true;for(int l=0;l<i;l++)if(d[i][l]!=d[j][f[l]]){ok=false;break;}if(ok){f[i]=j;self(self,i+1,used|(1<<j));}}};go(go,0,0);assert(ans>0&&128*40320%ans==0);return ans;}
int pc(U x){return popcount((uint64_t)x)+popcount((uint64_t)(x>>64));}
int first(U x){assert(x);return (uint64_t)x?countr_zero((uint64_t)x):64+countr_zero((uint64_t)(x>>64));}
struct R{U a,b;};
R sub(R r,U m,int s){U z=~(r.a|r.b);if(s==1)return {(r.a&~m)|(r.b&m),(r.b&~m)|(z&m)};return {(r.a&~m)|(z&m),(r.b&~m)|(r.a&m)};}
array<int,128> even,odd;array<U,256> emask;array<U,128> omask,cmask;bool possible[17][129][129];
void init(){int e=0,o=0;for(int x=0;x<256;x++)if(popcount((unsigned)x)%2==0)even[e++]=x;else odd[o++]=x;for(int v:even)for(int j=0;j<128;j++)if(popcount((unsigned)(v^even[j]))<=2)emask[v]|=U(1)<<j;for(int i=0;i<128;i++)for(int j=0;j<128;j++)if(popcount((unsigned)(odd[i]^even[j]))==1){omask[i]|=U(1)<<j;cmask[j]|=U(1)<<i;}
 for(int k=0;k<=16;k++)for(int a=0;a<=128;a++)for(int b=0;b<=128-a;b++){if(a+b>8*k)continue;for(int n=0;n<=k;n++)for(int p=0;p+n<=k;p++)if((2*(p-n)-(a-b))%3==0&&2*a+b<=8*(2*p+n)&&a+2*b<=8*(p+2*n))possible[k][a][b]=true;}}
long long nodes=0;vector<pair<int,int>> path;vector<vector<pair<int,int>>> solutions;
void dfs(R r,U p,U n,int k){nodes++;if(!(r.a|r.b)){solutions.push_back(path);return;}if(k==0||!possible[k][pc(r.a)][pc(r.b)])return;
 for(U m=p;m;){int y=first(m);U bit=U(1)<<y;m^=bit;R rr=sub(r,omask[y],1);if(!possible[k-1][pc(rr.a)][pc(rr.b)])p^=bit;}
 for(U m=n;m;){int y=first(m);U bit=U(1)<<y;m^=bit;R rr=sub(r,omask[y],-1);if(!possible[k-1][pc(rr.a)][pc(rr.b)])n^=bit;}
 int best=-1,bscore=100,extra=0;U avail=p|n;
 for(U m=r.a|r.b;m;){int x=first(m);U b=U(1)<<x;m^=b;U c=cmask[x]&avail;int m1=pc(c);if(!m1)return;bool pos=r.a&b;int mincon=(cmask[x]&(pos?p:n))?1:2;if(m1<mincon)return;extra+=mincon-1;int score=pc(c&p)+pc(c&n);if(score<bscore){best=x;bscore=score;}}
 if(pc(r.a|r.b)+extra>8*k)return;
 for(U m=cmask[best]&avail;m;){int y=first(m);U b=U(1)<<y;m^=b;for(int s:{1,-1})if((s==1?p:n)&b){path.push_back({y,s});dfs(sub(r,omask[y],s),p&~b,n&~b,k-1);path.pop_back();}p&=~b;n&=~b;}
 return;
}

int main(){
 init();vector<uint64_t>prev{0};
 const int expected[9]={0,1,4,10,65,357,3276,33192,381403};
 vector<vector<int>> known={{0,48,80,144,96,160,192,240,31,47,79,143,127,191,223,239},{0,12,20,24,228,232,240,252,7,11,19,31,227,239,247,251},{0,150,102,90,170,60,204,240,14,50,84,152,164,104,194,254},{0,3,29,225,30,226,252,255,1,2,28,31,224,227,253,254},{0,3,5,6,249,250,252,255,1,2,4,7,248,251,253,254}};
 vector<vector<int>> found;
 for(int e=1;e<=8;e++){
  if(e>1){unordered_set<uint64_t>curr;curr.reserve(prev.size()*15);for(auto z:prev){auto P=decode(z,e-1);for(int v:even)if(find(P.begin(),P.end(),v)==P.end()){P.push_back(v);curr.insert(canon(P));P.pop_back();}}prev.assign(curr.begin(),curr.end());sort(prev.begin(),prev.end());}
  assert(prev.size()==size_t(expected[e]));uint64_t mass=0;long long passed=0,n0=nodes;
  for(auto z:prev){auto P=decode(z,e);assert(P[0]==0);for(int i=0;i<e;i++){assert(popcount((unsigned)P[i])%2==0);for(int j=0;j<i;j++)assert(P[i]!=P[j]);}assert(canon(P)==z);mass+=128*40320/stabilizer(P);
   for(int s=0;s<(1<<e);s++){R r{~U(0),0};for(int j=0;j<e;j++)r=sub(r,emask[P[j]],(s>>j&1)?1:-1);if(!possible[16-e][pc(r.a)][pc(r.b)])continue;passed++;path.clear();solutions.clear();dfs(r,~U(0),~U(0),16-e);
    for(auto &sol:solutions){assert(e==8&&sol.size()==8&&s==255);vector<int>Q=P;for(auto[y,sgn]:sol){assert(sgn==1);Q.push_back(odd[y]);}sort(Q.begin()+e,Q.end());for(int x=0;x<256;x++){int count=0;for(int y:Q)count+=popcount((unsigned)(x^y))<=2;assert(count%3==1);}for(int x:Q)for(int y:Q)assert(find(Q.begin(),Q.end(),x^y)!=Q.end());found.push_back(Q);cout<<"solution:";for(int x:Q)cout<<" "<<x;cout<<"\n";}
   }
  }
  assert(mass==choose(128,e));cout<<"e="<<e<<" reps="<<prev.size()<<" mass="<<mass<<" passed="<<passed<<" nodes="<<nodes-n0<<"\n";
 }
 for(auto& Q:known)sort(Q.begin()+8,Q.end());sort(known.begin(),known.end());sort(found.begin(),found.end());assert(found==known);
 // Inspect the nine parity-extension coordinate restrictions on each linear space.
 for(auto Q:found){array<int,9>columns{};for(int j=0;j<9;j++)for(int i=0;i<16;i++){int b=j==8?(popcount((unsigned)Q[i])%2):((Q[i]>>j)&1);columns[j]|=b<<i;}sort(columns.begin(),columns.end());int zero=count(columns.begin(),columns.end(),0),classes=0;for(int j=zero;j<9;j++)if(j==zero||columns[j]!=columns[j-1])classes++;assert((zero==1&&classes==8)||(zero==0&&classes==5));}
 // Histogram counts: g in 0..M-58, Q lower bound and congruence, odd-witness incidence.
 for(int M:{62,63}){int E=9*M-512,H=M-58;long long base=0,newbound=0;auto walk=[&](auto&&self,int j,int rem,int Q,int parity,int s2,int s3)->void{if(j>H){if(rem==0&&Q>=(M==62?90:79)&&Q%4==(1024-27*M+4000)%4&&parity>=M&&s2>=12){base++;if(s3>=17)newbound++;}return;}for(int k=0;j*k<=rem;k++)self(self,j+1,rem-j*k,Q+j*j*k,parity+(j%2?(j+2)*k:0),s2+(j%2?k:0),s3+(j%3?k:0));};walk(walk,1,E,0,0,0,0);cout<<"M="<<M<<" histograms="<<base<<" after="<<newbound<<"\n";}
 cout<<"PASS minimum and equality classification; "<<found.size()<<" mixed-parity representatives\n";
}
