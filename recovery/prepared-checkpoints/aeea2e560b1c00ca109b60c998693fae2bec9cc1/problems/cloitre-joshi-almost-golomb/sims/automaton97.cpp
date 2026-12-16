// Exact almost-Golomb local-window automata, using linear-time local inversion.
#include <cassert>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <vector>
#include <string>
#include <unordered_map>
#include <algorithm>
#include <chrono>
#include <numeric>
using U=uint64_t;
using namespace std;
vector<int> generate(int r,int N){vector<int>a{0,1,2,2};if(r==2)a.insert(a.end(),{3,4,4});else a.push_back(2);int m=r==2?5:3;while(int(a.size())<=N){assert(m+1<int(a.size()));int l=a[m+1]-a[max(0,m+1-r)];assert(l>0&&l<=r);a.insert(a.end(),l,m++);}return a;}
int get(const string& s,int i){return (static_cast<unsigned char>(s[i>>3])>>(i&7))&1;}
void setbit(string& s,int i){s[i>>3]|=1u<<(i&7);}
// Window has center at A=2r+1. Return E0 and r consecutive difference bits.
pair<int,vector<int>> block(const string& w,int r,int u){int A=2*r+1;
 // Need L at n+u+t, t in [-r+2,2r-2]. Derive by sliding sums.
 int lo=1-r,hi=2*r-2; // extra L at lo is harmless, except u=-3; use actual lo=2-r
 lo=2-r;vector<int>L(hi-lo+1);int sum=0;for(int j=0;j<r;j++){int k=A+u+lo-j;assert(k>=0&&k<2*A+1);sum+=get(w,k);}L[0]=sum;
 for(int t=lo+1;t<=hi;t++){int k=A+u+t;assert(k<2*A+1&&k-r>=0);L[t-lo]=L[t-1-lo]+get(w,k)-get(w,k-r);}for(int a:L)assert(a>0&&a<=r);
 // Reconstruct h on [2-r,2r-1] by expanding positive run lengths.
 int xlo=2-r,xhi=2*r-1;vector<int>h(xhi-xlo+1);int pos=0;
 for(int j=0;pos<=xhi;j++){int ell=(j<=hi)?L[j-lo]:1;assert(j<=hi+1);for(int k=0;k<ell&&pos<=xhi;k++)h[pos++-xlo]=j;}
 pos=-1;for(int j=-1;pos>=xlo;j--){assert(j>=lo);int ell=L[j-lo];for(int k=0;k<ell&&pos>=xlo;k++)h[pos---xlo]=j;}
 // W(t) for t=1..2r-1, and inverse E_i=max{t: W(t)<=i}.
 vector<int> W(2*r);sum=0;for(int j=0;j<r;j++)sum+=h[1-j-xlo];W[1]=sum;
 for(int t=2;t<2*r;t++){sum+=h[t-xlo]-h[t-r-xlo];assert(sum>W[t-1]);W[t]=sum;}
 vector<int>E(r+1),d(r);int t=1;for(int i=0;i<=r;i++){while(t<2*r&&W[t]<=i)t++;E[i]=t-1;}for(int i=0;i<r;i++){d[i]=E[i+1]-E[i];assert(d[i]==0||d[i]==1);}return {E[0],d};}
struct Automaton {
 int r,A,N,K,bytes;vector<string> keys;unordered_map<string,int> ids;vector<int> tr,eo,doo;unordered_map<string,int> outids;
 vector<int> a;int distinct_out=0;
 Automaton(int rr):r(rr),A(2*r+1),N(2*r+6),K(2*A+1),bytes((K+7)/8),a(generate(r,r*N+A+3)){
  // Small states 0..N-1. Their string keys are not in ids.
  keys.resize(N);ids.reserve(1024);outids.reserve(1024);
 }
 string actual(int n){string s(bytes,0);for(int j=-A;j<=A;j++){assert(n+j>=0&&n+j+1<int(a.size()));if(a[n+j+1]>a[n+j])setbit(s,j+A);}return s;}
 int add(string s){auto [it,neww]=ids.emplace(s,keys.size());if(neww)keys.push_back(std::move(s));return it->second;}
 int out(int e,const vector<int>& d){string s(2+(r+7)/8,0);s[0]=e&255;s[1]=(e>>8)&255;for(int j=0;j<r;j++)if(d[j])setbit(s,16+j);auto [it,neww]=outids.emplace(s,outids.size());return it->second;}
 void build(){for(int q=0;q<int(keys.size());q++){
   if(q<N){int e=a[r*q];for(int j=0;j<r;j++)e-=a[max(0,q-j)];vector<int>d(r);for(int j=0;j<r;j++)d[j]=a[r*q+j+1]-a[r*q+j];eo.push_back(out(e,d));doo.push_back(a[q+1]-a[q]);for(int j=0;j<r;j++){int n=r*q+j;tr.push_back(n<N?n:add(actual(n)));}}
   else{string w=keys[q];vector<int> b(7*r);int e0=-1;for(int u=-3;u<=3;u++){// Only calculate blocks whose required input range and output slice overlap.
       int left=r*u,right=r*(u+1)-1;if(right < -A||left>r-1+A)continue;
       auto [e,d]=block(w,r,u);if(u==0){eo.push_back(out(e,d));e0=e;}copy(d.begin(),d.end(),b.begin()+(u+3)*r);
     }assert(e0>=0);doo.push_back(get(w,A));for(int j=0;j<r;j++){string s(bytes,0);for(int k=0;k<K;k++)if(b[3*r+j-A+k])setbit(s,k);tr.push_back(add(std::move(s)));}}
   if(q%100000==99999)cerr<<"r="<<r<<" processed="<<q+1<<" reachable="<<keys.size()<<'\n';
 }
 assert(tr.size()==keys.size()*r&&eo.size()==keys.size()&&doo.size()==keys.size());distinct_out=outids.size();
 }
 // Exact Moore partition refinement. Hash used only for candidate grouping; equality is literal.
 int minimize(const vector<int>& outputs){int S=keys.size();vector<int> c=outputs,n(S),order(S);iota(order.begin(),order.end(),0);int num=*max_element(c.begin(),c.end())+1;vector<U> h(S);
   for(int iter=0;;iter++){
     for(int q=0;q<S;q++){U a=1469598103934665603ULL; a=(a^U(c[q]))*1099511628211ULL;for(int j=0;j<r;j++)a=(a^U(c[tr[size_t(q)*r+j]]))*1099511628211ULL;h[q]=a;}
     auto eq=[&](int a,int b){if(c[a]!=c[b])return false;for(int j=0;j<r;j++)if(c[tr[size_t(a)*r+j]]!=c[tr[size_t(b)*r+j]])return false;return true;};
     auto less=[&](int a,int b){if(h[a]!=h[b])return h[a]<h[b];if(c[a]!=c[b])return c[a]<c[b];for(int j=0;j<r;j++){int x=c[tr[size_t(a)*r+j]],y=c[tr[size_t(b)*r+j]];if(x!=y)return x<y;}return false;};
     sort(order.begin(),order.end(),less);int cnt=1;n[order[0]]=0;for(int i=1;i<S;i++){if(h[order[i]]!=h[order[i-1]]||!eq(order[i],order[i-1]))cnt++;n[order[i]]=cnt-1;}c.swap(n);assert(cnt>=num);if(cnt==num)return cnt;num=cnt;}
 }
};
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):2,hi=argc>2?atoi(argv[2]):lo;for(int r=lo;r<=hi;r++){
 auto start=chrono::steady_clock::now();Automaton a(r);a.build();int dm=a.minimize(a.doo),em=a.minimize(a.eo);auto ms=chrono::duration_cast<chrono::milliseconds>(chrono::steady_clock::now()-start).count();cout<<r<<','<<a.keys.size()<<','<<a.distinct_out<<','<<dm<<','<<em<<','<<ms<<endl;
 }}
