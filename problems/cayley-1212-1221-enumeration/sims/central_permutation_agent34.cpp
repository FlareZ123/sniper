#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std;
using I=uint64_t;
using V=vector<int>;
struct Side{V w,f,c;};
I choose(int n,int k){if(k<0||n<k||n<0)return 0; I v=1;for(int j=1;j<=k;++j)v=v*(n-j+1)/j;return v;}
void sides(int h,int mn,Side& x,vector<Side>& out){out.push_back(x);for(int b=0;b<h;++b){if(!x.w.empty()&&x.w.back()==b)continue; bool free=b<=mn;if(!free&&x.c[b])continue;x.w.push_back(b);++(free?x.f[b]:x.c[b]);sides(h,min(mn,b),x,out);--(free?x.f[b]:x.c[b]);x.w.pop_back();}}
bool avoids(const V& w,int h){int first[8],last[8],c[8];fill(first,first+h,-1);fill(last,last+h,-1);for(int i=0;i<(int)w.size();++i){int b=w[i];if(first[b]<0)first[b]=i;last[b]=i;}for(int a=0;a<h;++a){fill(c,c+h,0);for(int i=first[a]+1;i<last[a];++i){int b=w[i];if(b>a&&++c[b]==2)return false;}}return true;}
I inflate(const V& f,const V& c,const V& m){I v=1;for(int b=0;b<(int)m.size();++b){if(f[b]==0){if(m[b]-1!=c[b])return 0;}else v*=choose(m[b]-c[b]-2,f[b]-1);}return v;}
I direct(const V& m){int h=m.size();V x,pi(h);iota(pi.begin(),pi.end(),0);for(int b=0;b<h;++b)for(int j=1;j<m[b];++j)x.push_back(b);I count=0;do{for(int j=0;j<=(int)x.size();++j){do{V w;w.reserve(x.size()+h);w.insert(w.end(),x.begin(),x.begin()+j);w.insert(w.end(),pi.begin(),pi.end());w.insert(w.end(),x.begin()+j,x.end());count+=avoids(w,h);}while(next_permutation(pi.begin(),pi.end()));}}while(next_permutation(x.begin(),x.end()));return count;}
int main(){for(int h=1;h<=4;++h){vector<Side> ss;Side x{{},V(h),V(h)};sides(h,h,x,ss);vector<V> tests;for(int m=1;m<=(h<=3?5:3);++m)tests.push_back(V(h,m));if(h>=2){V m(h,3);m[0]=4;m[h-1]=2;tests.push_back(m);}vector<I> totals(tests.size()), diag(h+3);V maxdeg(h,-1);int maxsum=-1;I legal=0,positive=0;V pi(h);iota(pi.begin(),pi.end(),0);for(const auto& l:ss)for(const auto& r:ss){V f(h),c(h);for(int b=0;b<h;++b){f[b]=l.f[b]+r.f[b];c[b]=l.c[b]+r.c[b];}do{V w=l.w;w.insert(w.end(),pi.begin(),pi.end());w.insert(w.end(),r.w.rbegin(),r.w.rend());if(!avoids(w,h))continue;++legal;int F=accumulate(f.begin(),f.end(),0);assert(F<=2*h);for(int b=0;b<h;++b){bool both=l.f[b]+l.c[b]>0&&r.f[b]+r.c[b]>0;assert(f[b]<=(both?2:h-b));assert(c[b]<=2);}if(*min_element(f.begin(),f.end())>0){++positive;maxsum=max(maxsum,F-h);for(int b=0;b<h;++b)maxdeg[b]=max(maxdeg[b],f[b]-1);}for(int i=0;i<(int)tests.size();++i)totals[i]+=inflate(f,c,tests[i]);for(int i=0;i<(int)diag.size();++i)diag[i]+=inflate(f,c,V(h,4+i));}while(next_permutation(pi.begin(),pi.end()));}assert(maxsum==h);for(int b=0;b<h;++b)assert(maxdeg[b]==max(1,h-b-1));cout<<"h="<<h<<" sides="<<ss.size()<<" legal="<<legal<<" positive="<<positive<<" degree="<<maxsum<<" coord=";for(int d:maxdeg)cout<<d<<",";cout<<"\n";for(int i=0;i<(int)tests.size();++i){I n=direct(tests[i]);assert(n==totals[i]);cout<<"  m=";for(int v:tests[i])cout<<v<<",";cout<<" H="<<n<<"\n";}cout<<"  stable diagonal m=4..: ";for(I n:diag)cout<<n<<",";cout<<"\n";for(int d=0;d<h;++d){for(int i=0;i+1<(int)diag.size();++i)diag[i]=diag[i+1]-diag[i];diag.pop_back();}assert(diag[0]>0);for(I n:diag)assert(n==diag[0]);cout<<"  h-th difference="<<diag[0]<<"\n"<<flush;}cout<<"PASS\n";}
