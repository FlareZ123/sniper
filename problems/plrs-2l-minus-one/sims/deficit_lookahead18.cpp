#include <algorithm>
#include <array>
#include <cassert>
#include <cstdlib>
#include <functional>
#include <cstdint>
#include <iostream>
#include <limits>
#include <map>
#include <stdexcept>
#include <vector>
using I=long long; using U=unsigned long long;
struct Result {I f,x,mass;};
// Sparse integer coefficient sweep. With no wrap, stop may be arbitrary.
Result sweep(const std::vector<I>&v,I L=0,I stop=std::numeric_limits<I>::max(),std::vector<std::pair<I,I>>* positives=nullptr){
 // The search degree cap and F <= (|V|+2)(deg V+1)-1 ensure this
 // event storage fits for E <= 20. A bounds check is kept on every write.
 constexpr size_t CAP=200001;
 static std::array<I,CAP> val{};
 static std::array<uint64_t,CAP> seen{};
 static uint64_t gen=0;
 static std::vector<I> heap;
 if(++gen==0){seen.fill(0);gen=1;}
 heap.clear();
 auto add=[&](I n,I x){if(n<0||n>=(I)CAP)throw std::runtime_error("event index cap");if(seen[n]!=gen){seen[n]=gen;val[n]=x;heap.push_back(n);std::push_heap(heap.begin(),heap.end(),std::greater<I>());}else val[n]+=x;};
 for(auto a:v)add(a,1);
 I mass=0;
 while(!heap.empty()){std::pop_heap(heap.begin(),heap.end(),std::greater<I>());I n=heap.back(),x=val[n];heap.pop_back();if(n>stop)break;if(x<0)return{n,x,mass};if(!x)continue;mass+=x;
 if(!L && mass>(I)v.size())throw std::runtime_error("unwrapped mass");
 if(L && mass>2*(I)v.size())throw std::runtime_error("wrapped mass");
 if(positives)positives->push_back({n,x});
 for(auto a:v){add(n+a,-x);add(n+a+1,x);}if(L)add(n+L,x);}
 if(!L && stop==std::numeric_limits<I>::max())throw std::runtime_error("unexpected termination");
 return{-1,0,mass};
}
struct Stats {U nodes=0,lookprune=0,lookcopies=0,predcopies=0,latecopies=0,leaves=0,profiles=0,lengths=0,passes=0;I maxk=0,maxl=0,maxkp=0,maxlp=0;};
I count(const std::vector<I>&v,I n){auto p=std::equal_range(v.begin(),v.end(),n);return p.second-p.first;}
void insert(std::vector<I>&v,I n,I c){v.insert(std::upper_bound(v.begin(),v.end(),n),(size_t)c,n);}
// All remaining coefficients at indices >= cursor. The degree bound is necessary
// for every full candidate that passes the unwrapped test (A77).
bool predecessors(std::vector<I>&v,I cursor,int E,I cap,Stats& st){
 if(v.back()>cap||v.size()>(size_t)E)return false;
 // Descending order is crucial: a new required predecessor is smaller than the
 // current exponent, and will be visited in this very pass.
 for(I n=v.back();;){
  I c=count(v,n),p=count(v,n-1),need=c/2-p;
  if(need>0){if(n-1<cursor||v.size()+need>(size_t)E)return false;insert(v,n-1,need);st.predcopies+=need;}
  auto it=std::lower_bound(v.begin(),v.end(),n);if(it==v.begin())break;n=*--it;
 }
 return count(v,v.front())==1;
}
// Positive q jumps at n in [s,s+k) are determined by coefficients below s.
// A completion with an unknown exponent >=s is tested through at least s+k.
bool window(std::vector<I>&v,I s,int E,I cap,Stats&st,const std::vector<std::pair<I,I>>&u){
 if(v.size()==(size_t)E)return true;
 const I k=v.front();
 std::vector<I> prefix(v.begin(),std::lower_bound(v.begin(),v.end(),s));
 std::vector<std::pair<I,I>> dq;
 I below=0;
 for(I a:prefix)for(auto [b,x]:u){if(b>=s)break;I n=a+b;if(n<s)below+=x;if(n>=s && n<s+k)dq.push_back({n,x});if(n+1>=s && n+1<s+k)dq.push_back({n+1,-x});}
 if(k+1>I(E)*(E-1)-below)return false;
 std::sort(dq.begin(),dq.end());
 for(size_t i=0;i<dq.size();){size_t j=i+1;I n=dq[i].first,jump=dq[i].second;while(j<dq.size()&&dq[j].first==n){jump+=dq[j].second;++j;}I need=jump-count(v,n);if(need>0){if(n>cap||v.size()+need>(size_t)E)return false;insert(v,n,need);st.lookcopies+=need;}i=j;}
 return true;
}
// Even when some mandatory V copies lie beyond s, their pair sums with U_{<s}
// are fixed. Every final tail [m,m+k] must have k+1 distinct pair sums.
// Outside-window pairs and repeated pair representations cannot cover new slots.
bool tailbudget(const std::vector<I>&v,I s,int E,const std::vector<std::pair<I,I>>&u){
 I fixed=0,m0=std::max(v.back(),s),k=v.front();std::vector<I> sums;
 for(auto [b,x]:u){if(b>=s)break;for(I a:v){fixed+=x;if(a+b>=m0)sums.push_back(a+b);}}
 I spare=I(E)*(E-1)-fixed;if(spare<0)return false;if(spare>=k+1)return true;
 std::sort(sums.begin(),sums.end());sums.erase(std::unique(sums.begin(),sums.end()),sums.end());I best=0;
 for(size_t l=0,r=0;l<sums.size();++l){if(r<l)r=l;while(r<sums.size()&&sums[r]-sums[l]<=k)++r;best=std::max<I>(best,r-l);}
 return spare+best>=k+1;
}
void rec(std::vector<I> v,I s,int E,I cap,Stats&st,bool enable=true){
 ++st.nodes;
 if(!predecessors(v,s,E,cap,st))return;
 std::vector<std::pair<I,I>> u;auto r=sweep(v,0,std::numeric_limits<I>::max(),&u);
 if(v.size()<(size_t)E && r.f<s)return;
 if(enable && v.size()<(size_t)E){size_t old=v.size();if(!window(v,s,E,cap,st,u)){++st.lookprune;return;}if(!predecessors(v,s,E,cap,st))return;if(v.size()<(size_t)E&&!tailbudget(v,s,E,u)){++st.lookprune;return;}if(v.size()!=old)r=sweep(v);}
 const I k=v.front(),m=v.back();int rem=E-v.size();I F=r.f;
 if(!rem){++st.leaves;if(F>=m+k+1){++st.profiles;st.maxk=std::max(st.maxk,k);st.maxl=std::max(st.maxl,F-k);for(I L=m+1;L<=F-k;++L){++st.lengths;if(sweep(v,L,2*L-2).f<0){++st.passes;st.maxkp=std::max(st.maxkp,k);st.maxlp=std::max(st.maxlp,L);std::cout<<"PASS E="<<E<<" L="<<L<<" V=";for(I a:v)std::cout<<a<<",";std::cout<<"\n";}}}return;}
 if(F<s)return;
 // Early case: choose smallest unknown index and its entire multiplicity.
 // All earlier coefficients are now fixed, so the doubling cap is exact.
 for(I a=s;a<=std::min(cap,F-k-1);++a){I hi=std::min<I>(rem,1+2*count(v,a-1)-count(v,a));for(I c=1;c<=hi;++c){auto w=v;insert(w,a,c);rec(w,a+1,E,cap,st,enable);}}
 // Late case: original A18 exact first-negative coefficient argument.
 I need=-r.x;if(F<=cap&&need<=rem){auto w=v;insert(w,F,need);st.latecopies+=need;rec(w,std::max(s,F-k),E,cap,st,enable);}
}
int main(int argc,char**argv){if(argc<4)return 1;int E=atoi(argv[1]);I lo=atoll(argv[2]),hi=atoll(argv[3]);if(E<3||E>20||lo<2||hi>I(E)*(E-1)-1)return 1;bool enable=argc<5||atoi(argv[4])!=0;I cap=I(E)*E*E-E-1;U alln=0,allp=0,alll=0,allpass=0;I mk=0,ml=0,mpk=0,mpl=0;for(I k=lo;k<=hi;++k){Stats st;rec({k},k+1,E,cap,st,enable);alln+=st.nodes;allp+=st.profiles;alll+=st.lengths;allpass+=st.passes;mk=std::max(mk,st.maxk);ml=std::max(ml,st.maxl);mpk=std::max(mpk,st.maxkp);mpl=std::max(mpl,st.maxlp);std::cout<<"K "<<k<<" nodes "<<st.nodes<<" lookprune "<<st.lookprune<<" lookcopies "<<st.lookcopies<<" predcopies "<<st.predcopies<<" latecopies "<<st.latecopies<<" profiles "<<st.profiles<<" lengths "<<st.lengths<<" passes "<<st.passes<<" maxL "<<st.maxl<<std::endl;}std::cout<<"SUMMARY "<<E<<" nodes "<<alln<<" profiles "<<allp<<" lengths "<<alll<<" passes "<<allpass<<" maxk "<<mk<<" maxL "<<ml<<" wrapped maxk "<<mpk<<" maxL "<<mpl<<std::endl;}
