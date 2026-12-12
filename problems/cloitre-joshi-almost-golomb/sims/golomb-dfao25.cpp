// Exact reachable-window DFAO and Moore minimization for almost Golomb corrections.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstring>
#include <iostream>
#include <string>
#include <unordered_map>
#include <vector>
using namespace std;
using U=uint64_t;
struct Solver {
 int r,A,N,len,K,words; vector<int>a; vector<string> keys; unordered_map<string,int> ids;
 vector<int> tr, dout, eout; unordered_map<string,int> eids;
 Solver(int r):r(r),A(2*r+1),N(2*r+6),len(2*A+1),K(N*r+A+r+4),words((len+63)/64){
  a.assign(K+1,0);a[1]=1;a[2]=a[3]=2;int m=3,p=4;
  if(r>=3){a[4]=2;p=5;}else{a[4]=3;a[5]=a[6]=4;p=7;m=5;}
  while(p<=K){assert(m+1<p);int L=a[m+1]-a[max(0,m+1-r)];assert(L>=1&&L<=r);for(int i=0;i<L&&p<=K;i++)a[p++]=m;m++;}
  keys.resize(N);dout.resize(N);eout.resize(N);
 }
 int d(int n){return n<0?0:a[n+1]-a[n];}
 void setbit(vector<U>&v,int pos){v[pos/64]|=U(1)<<(pos%64);}
 string slice(const vector<U>&v,int pos,int n){int w=(n+63)/64;string s(8*w,'\0');for(int i=0;i<w;i++){int b=pos+64*i,p=b/64,k=b%64;U x=p<(int)v.size()?v[p]>>k:0;if(k&&p+1<(int)v.size())x|=v[p+1]<<(64-k);if(i==w-1&&n%64)x&=(U(1)<<(n%64))-1;memcpy(&s[8*i],&x,8);}return s;}
 int intern(string s){auto it=ids.find(s);if(it!=ids.end())return it->second;int id=keys.size();ids.emplace(s,id);keys.push_back(move(s));dout.push_back(-1);eout.push_back(-1);return id;}
 int state(int n){if(n<N)return n;vector<U> v(words);for(int j=0;j<len;j++)if(d(n-A+j))setbit(v,j);return intern(slice(v,0,len));}
 int eclass(int e0,string s){s.append((char*)&e0,sizeof(e0));auto [it,neww]=eids.emplace(s,eids.size());return it->second;}
 void process(int id){
  if(id<N){dout[id]=d(id);vector<U> v((r+63)/64);for(int j=0;j<r;j++)if(d(r*id+j))setbit(v,j);int S=0;for(int j=0;j<r;j++)S+=a[max(0,id-j)];eout[id]=eclass(a[r*id]-S,slice(v,0,r));for(int j=0;j<r;j++)tr.push_back(state(r*id+j));return;}
  // Copy the key, since interning children can reallocate keys.
  string s=keys[id];vector<U> bits(words);memcpy(bits.data(),s.data(),8*words);
  vector<int> pref(len+1);for(int j=0;j<len;j++)pref[j+1]=pref[j]+((bits[j/64]>>(j%64))&1);
  dout[id]=(bits[A/64]>>(A%64))&1;
  auto L=[&](int t){int i=A+t;assert(i<len&&i-r+1>=0);return pref[i+1]-pref[i-r+1];};
  vector<U> out((7*r+63)/64);vector<int> h(3*r-1);int e0=0;
  for(int u=-3;u<=3;u++){
   auto H=[&](int t)->int&{assert(t>=1-r&&t<=2*r-1);return h[t+r-1];};
   int label=0,next=L(u);assert(next>=1&&next<=r);
   for(int t=0;t<=2*r-1;t++){if(t==next){++label;if(t<2*r-1){int l=L(u+label);assert(l>=1&&l<=r);next+=l;}}H(t)=label;}
   label=-1;next=L(u-1);assert(next>=1&&next<=r);
   for(int t=1;t<=r-1;t++){if(t>next){--label;int l=L(u+label);assert(l>=1&&l<=r);next+=l;}H(-t)=label;}
   int W=0, J=0;for(int j=0;j<r;j++)W+=H(-j);assert(W<=0);
   for(int t=1;t<=2*r-1;t++){int inc=H(t)-H(t-r);assert(inc>0);W+=inc;if(W<=0)J++;if(W>=1&&W<=r)setbit(out,(u+3)*r+W-1);if(W>=r)break;}
   assert(W>=r);if(u==0)e0=J;
  }
  eout[id]=eclass(e0,slice(out,3*r,r));
  for(int j=0;j<r;j++)tr.push_back(intern(slice(out,3*r+j-A,len)));
 }
 struct Hash {const Solver*s;const vector<int>*c;size_t operator()(int i)const{U h=0x9e3779b97f4a7c15ULL+(*c)[i];for(int j=0;j<s->r;j++){U x=(*c)[s->tr[size_t(i)*s->r+j]];h=(h^(x+0x9e3779b97f4a7c15ULL+(h<<6)+(h>>2)));}return h;}};
 struct Eq {const Solver*s;const vector<int>*c;bool operator()(int i,int j)const{if((*c)[i]!=(*c)[j])return false;for(int k=0;k<s->r;k++)if((*c)[s->tr[size_t(i)*s->r+k]]!=(*c)[s->tr[size_t(j)*s->r+k]])return false;return true;}};
 pair<int,int> minimize(vector<int> cls){int prev=*max_element(cls.begin(),cls.end())+1,round=0,n=keys.size();for(;;){unordered_map<int,int,Hash,Eq> groups(0,Hash{this,&cls},Eq{this,&cls});groups.reserve(prev*2+10);vector<int> nx(n);for(int i=0;i<n;i++){auto [it,neww]=groups.emplace(i,groups.size());nx[i]=it->second;}int cnt=groups.size();round++;assert(cnt>=prev);if(cnt==prev)return {cnt,round};cls.swap(nx);prev=cnt;}}
 void run(){for(int i=0;i<(int)keys.size();i++)process(i);assert(tr.size()==size_t(keys.size())*r);auto [dc,dr]=minimize(dout);auto [ec,er]=minimize(eout);cout<<r<<","<<keys.size()<<","<<dc<<","<<ec<<","<<dr<<","<<er<<","<<eids.size()<<"\n";}
};
int main(int argc,char**argv){int lo=argc>1?atoi(argv[1]):2,hi=argc>2?atoi(argv[2]):30;cout<<"r,window,d,E,d_round,E_round,E_alphabet\n";for(int r=lo;r<=hi;r++){Solver s(r);s.run();cout.flush();}}
