// Adapted from A18's forced-late-copy support enumeration. Run with argument 11.
// Extrema under the unwrapped test and under actual wrapped test.
#include <algorithm>
#include <cstdlib>
#include <iostream>
#include <vector>
#include <map>
#include <limits>
#include <stdexcept>
using I=long long;
struct Result{I f,x,mass;};
Result sweep(const std::vector<I>&v,I L=0,I stop=std::numeric_limits<I>::max()){
 std::map<I,I> e;for(auto a:v)++e[a];I mass=0;
 while(!e.empty()){auto it=e.begin();I n=it->first,x=it->second;e.erase(it);if(n>stop)break;if(x<0)return{n,x,mass};if(!x)continue;mass+=x;
 if(!L && mass>(I)v.size())throw std::runtime_error("unwrapped mass");
 if(L && mass>2*(I)v.size())throw std::runtime_error("wrapped mass");
 for(auto a:v){e[n+a]-=x;e[n+a+1]+=x;}if(L)e[n+L]+=x;}
 if(!L)throw std::runtime_error("unexpected termination");
 return{-1,0,mass};
}
bool feasible(const std::vector<I>&v,I cursor,int rem){if(v.size()>1&&v[1]==v[0])return false;I need=0;for(size_t i=0;i<v.size();){size_t j=i+1;while(j<v.size()&&v[j]==v[i])++j;I cnt=j-i,prev=std::count(v.begin(),v.end(),v[i]-1);I missing=cnt/2-prev;if(missing>0){if(v[i]-1<cursor)return false;need+=missing;}i=j;}return need<=rem;}
I maxk=0,maxl=0,maxkp=0,maxlp=0,cases=0;std::vector<I>maxlv;
void rec(const std::vector<I>&v,I cursor,int e){int j=v.size(),rem=e-j;if(!feasible(v,cursor,rem))return;auto res=sweep(v);I F=res.f,m=v.back(),k=v.front();if(!rem){if(F>=m+k+1){++cases;maxk=std::max(maxk,k);if(F-k>maxl){maxl=F-k;maxlv=v;}for(I L=m+1;L<=F-k;++L)if(sweep(v,L,2*L-2).f<0){maxkp=std::max(maxkp,k);maxlp=std::max(maxlp,L);}}return;}if(F<cursor)return;
 for(I a=cursor;a<=F-k-1;++a){std::vector<I>w=v;w.insert(std::upper_bound(w.begin(),w.end(),a),a);rec(w,a,e);}I need=-res.x;if(need<=rem){std::vector<I>w=v;w.insert(std::upper_bound(w.begin(),w.end(),F),(size_t)need,F);rec(w,std::max(cursor,F-k),e);}}
int main(int argc,char**argv){int maxe=argc>1?atoi(argv[1]):11;if(maxe>12 || maxe<3)return 1;
 for(int e=3;e<=maxe;++e){maxk=maxl=maxkp=maxlp=cases=0;maxlv.clear();for(I k=2;k<=I(e)*(e-1)-1;++k)rec({k},k+1,e);std::cout<<e<<" unwrapped profiles "<<cases<<" max k "<<maxk<<" max L "<<maxl<<" pass max k "<<maxkp<<" pass max L "<<maxlp<<" maxlv ";for(auto a:maxlv)std::cout<<a<<",";std::cout<<std::endl;}}
