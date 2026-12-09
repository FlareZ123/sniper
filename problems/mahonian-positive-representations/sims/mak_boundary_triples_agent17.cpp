// Exact finite distribution census for Q + contiguous triples + prefix/suffix triples.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <map>
#include <numeric>
#include <unordered_map>
#include <vector>
using namespace std;
using A6=array<int,6>;
struct Word {int q, inv; vector<int> p;};
vector<int> stdord(vector<int> a){vector<int>b=a; for(size_t i=0;i<a.size();i++)b[i]=count_if(a.begin(),a.end(),[&](int x){return x<a[i];});return b;}
vector<vector<int>> p3;
int pidx(vector<int> a){auto b=stdord(a);auto it=find(p3.begin(),p3.end(),b);assert(it!=p3.end());return it-p3.begin();}
vector<Word> words(int n){vector<Word> out;vector<int>w(n);iota(w.begin(),w.end(),0);do{Word a={0,0,{}};for(int i=0;i<n;i++){for(int j=i+1;j<n;j++)a.inv+=w[i]>w[j];if(i+1<n&&w[i]>w[i+1]){for(int j=i+2;j<n;j++)a.q+=w[j]<w[i];for(int j=0;j<i;j++)a.q+=w[j]<w[i+1];}if(i+2<n)a.p.push_back(pidx({w[i],w[i+1],w[i+2]}));}out.push_back(a);}while(next_permutation(w.begin(),w.end()));return out;}
vector<int> hist(const vector<Word>&ws,int n){vector<int>h(n*(n-1)/2+1);for(auto&w:ws)h[w.inv]++;return h;}
struct Tab {A6 x{},y{};uint32_t h=0;};
struct Cand {A6 c,x,y;};
int eval(const Word&w,const Cand&a){int v=w.q+a.c[w.p.back()]+a.x[w.p.front()]+a.y[w.p.back()];for(size_t i=1;i+1<w.p.size();i++)v+=a.x[w.p[i]]+a.y[w.p[i]];return v;}
bool pass(const vector<Word>&ws,const vector<int>&H,const Cand&a){vector<int>h=H;for(auto&w:ws){int v=eval(w,a);if(v<0||v>=(int)H.size()||--h[v]<0)return false;}return true;}
vector<Tab> tabs(const A6&c,int g,const vector<Word>&ws4,int maxn,bool fixed){
 array<int,3>r=g?array<int,3>{5,1,3}:array<int,3>{0,2,4};array<int,3>s=g?array<int,3>{5,2,4}:array<int,3>{0,1,3};
 array<array<vector<int>,3>,3>B;for(auto&w:ws4){auto i=find(r.begin(),r.end(),w.p.front());if(i==r.end())continue;auto j=find(s.begin(),s.end(),w.p.back());assert(j!=s.end());B[i-r.begin()][j-s.begin()].push_back(w.q+c[w.p.back()]);}
 for(auto&row:B)for(auto&b:row)assert(!b.empty());
 auto limits=[&](int i,int j,int off){auto p=minmax_element(B[i][j].begin(),B[i][j].end());return pair<int,int>{-*p.first-off,6-*p.second-off};};
 vector<Tab>out;
 auto lim=limits(0,0,0);
 for(int v=lim.first;v<=lim.second;v++){
  if(fixed&&v!=g)continue;
  bool valid=true;for(int n=4;n<=maxn;n++){int val=(g?(n-1)*(n-2)/2:0)+c[r[0]]+(n-3)*v;if(val<0||val>n*(n-1)/2)valid=false;}
  if(!valid)continue;
  auto X1=limits(1,0,v),X2=limits(2,0,v),Y1=limits(0,1,0),Y2=limits(0,2,0);
  for(int x1=X1.first;x1<=X1.second;x1++)for(int x2=X2.first;x2<=X2.second;x2++)for(int y1=Y1.first;y1<=Y1.second;y1++)for(int y2=Y2.first;y2<=Y2.second;y2++){
   array<int,3>X={0,x1,x2},Y={v,y1,y2};uint32_t h=0;bool ok=true;
   for(int i=0;i<3&&ok;i++)for(int j=0;j<3&&ok;j++)for(int b:B[i][j]){int k=b+X[i]+Y[j];if(k<0||k>6){ok=false;break;}h+=1u<<(4*k);}
   if(ok){Tab a;for(int i=0;i<3;i++){a.x[r[i]]=X[i];a.y[s[i]]=Y[i];}a.h=h;out.push_back(a);}
  }
 }
 return out;
}
void print(A6 a){for(int x:a)cout<<x<<' ';cout<<"| ";}
int natural_main(int argc,char**argv){int N=argc>1?stoi(argv[1]):6;bool fixed=argc>2&&string(argv[2])=="fixed";assert(N>=4&&N<=8);vector<int>p={0,1,2};do{p3.push_back(p);}while(next_permutation(p.begin(),p.end()));vector<vector<Word>>W(N+1);vector<vector<int>>H(N+1);for(int n=3;n<=N;n++){W[n]=words(n);H[n]=hist(W[n],n);}A6 q{};for(auto&w:W[3])q[w.p.front()]=w.q;
 uint32_t target=0;for(int i=0;i<7;i++)target+=uint32_t(H[4][i])<<(4*i);
 A6 z={0,1,1,2,2,3};uint64_t t0=0,t1=0;vector<uint64_t>counts(N+1);vector<Cand>out;
 do{if(argc>3&&z[0]!=stoi(argv[3]))continue;if(argc>4&&(z[1]>1)!=bool(stoi(argv[4])))continue;A6 c;for(int i=0;i<6;i++)c[i]=z[i]-q[i];auto A=tabs(c,0,W[4],N,fixed),B=tabs(c,1,W[4],N,fixed);t0+=A.size();t1+=B.size();unordered_map<uint32_t,vector<Tab>>M;for(auto&a:A)M[a.h].push_back(a);
 for(auto&b:B){bool ok=true;for(int k=0;k<7;k++)if(((b.h>>(4*k))&15)>((target>>(4*k))&15))ok=false;if(!ok)continue;auto it=M.find(target-b.h);if(it==M.end())continue;for(auto&a:it->second){Cand v{c};for(int i=0;i<6;i++){v.x[i]=a.x[i]+b.x[i];v.y[i]=a.y[i]+b.y[i];}counts[4]++;int n=5;for(;n<=N;n++){if(!pass(W[n],H[n],v))break;counts[n]++;}if(n>N&&N>=5)out.push_back(v);}}
 }while(next_permutation(z.begin(),z.end()));
 cout<<"table counts "<<t0<<" "<<t1<<"\n";for(int n=4;n<=N;n++)cout<<"S"<<n<<" "<<counts[n]<<"\n";for(auto&a:out){print(a.c);print(a.x);print(a.y);cout<<"\n";}
 return 0;
}

struct C2 {A6 x,z,t;};
int eval2(const Word&w,const C2&a){int v=w.q+a.x[w.p.front()]+a.z[w.p.back()];for(size_t i=1;i+1<w.p.size();i++)v+=a.t[w.p[i]];return v;}
bool pass2(const vector<Word>&ws,const vector<int>&H,const C2&a){vector<int>h=H;for(auto&w:ws){int v=eval2(w,a);if(v<0||v>=(int)H.size()||--h[v]<0)return false;}return true;}
struct Shift{int t;array<int,11>h;};
using Opt=array<vector<Shift>,6>;
Opt shifts(const C2&a,const vector<Word>&w5,const vector<int>&h5,int maxn){
 array<vector<int>,6> base;for(auto&w:w5)base[w.p[1]].push_back(w.q+a.x[w.p.front()]+a.z[w.p.back()]);Opt o;
 for(int p=0;p<6;p++){
  auto mm=minmax_element(base[p].begin(),base[p].end());assert(!base[p].empty());
  for(int t=-*mm.first;t<=10-*mm.second;t++){
   bool ok=true;if(p==0||p==5)for(int n=5;n<=maxn;n++){int q=p==0?0:(n-1)*(n-2)/2;int val=q+a.x[p]+a.z[p]+(n-4)*t;if(val<0||val>n*(n-1)/2)ok=false;}if(!ok)continue;
   array<int,11>h{};for(int b:base[p])h[b+t]++;for(int i=0;i<11;i++)if(h[i]>h5[i])ok=false;if(ok)o[p].push_back({t,h});
  }
 }
 return o;
}
void rec(const Opt&o,const A6&ix,int p,array<int,11>&h,C2&a,const vector<vector<Word>>&W,const vector<vector<int>>&H,vector<uint64_t>&counts,vector<C2>&out){
 if(p==6){counts[5]++;int n=6;for(;n<(int)W.size();n++){if(!pass2(W[n],H[n],a))break;counts[n]++;}if(n==(int)W.size())out.push_back(a);return;}
 int q=ix[p];for(auto&s:o[q]){bool ok=true;for(int i=0;i<11;i++)if(s.h[i]>h[i]){ok=false;break;}if(!ok)continue;for(int i=0;i<11;i++)h[i]-=s.h[i];a.t[q]=s.t;rec(o,ix,p+1,h,a,W,H,counts,out);for(int i=0;i<11;i++)h[i]+=s.h[i];}
}
int main(int argc,char**argv){if(argc>1&&string(argv[1])=="natural")return natural_main(argc-1,argv+1);int N=argc>1?stoi(argv[1]):6;assert(N>=5&&N<=8);vector<int>p={0,1,2};do{p3.push_back(p);}while(next_permutation(p.begin(),p.end()));vector<vector<Word>>W(N+1);vector<vector<int>>H(N+1);for(int n=4;n<=N;n++){W[n]=words(n);H[n]=hist(W[n],n);}uint32_t target=0;for(int i=0;i<7;i++)target+=uint32_t(H[4][i])<<(4*i);
 A6 c{};auto A=tabs(c,0,W[4],4,false),B=tabs(c,1,W[4],4,false);cout<<"table counts "<<A.size()<<" "<<B.size()<<"\n";unordered_map<uint32_t,vector<Tab>>M;for(auto&a:A)M[a.h].push_back(a);vector<uint64_t>counts(N+1);vector<C2>out;
 for(auto&b:B){bool ok=true;for(int k=0;k<7;k++)if(((b.h>>(4*k))&15)>((target>>(4*k))&15))ok=false;if(!ok)continue;auto it=M.find(target-b.h);if(it==M.end())continue;for(auto&a:it->second){C2 v{};for(int i=0;i<6;i++){v.x[i]=a.x[i]+b.x[i];v.z[i]=a.y[i]+b.y[i];}counts[4]++;
   auto o=shifts(v,W[5],H[5],N);A6 ix={0,1,2,3,4,5};sort(ix.begin(),ix.end(),[&](int i,int j){return o[i].size()<o[j].size();});if(o[ix[0]].empty())continue;array<int,11>h;copy(H[5].begin(),H[5].end(),h.begin());rec(o,ix,0,h,v,W,H,counts,out);
 }}
 for(int n=4;n<=N;n++)cout<<"S"<<n<<" "<<counts[n]<<"\n";for(auto&a:out){print(a.x);print(a.z);print(a.t);cout<<"\n";}
}
