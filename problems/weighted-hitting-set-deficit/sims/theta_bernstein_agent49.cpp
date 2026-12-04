#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <limits>
#include <numeric>
#include <vector>
using namespace std;
using I=int64_t;
const I SCALE=1000000000LL, GRID=1LL<<30;
int n,m,N; vector<int> masks,deg,stride; vector<vector<int>> inc; vector<I> coeff;
I target; long long visited,pruned,certified; int maxdepth; I best=INT64_MAX; long long node_limit=10000000;
I narrow(__int128 x){if(x<INT64_MIN || x>INT64_MAX) {cerr<<"integer overflow\n";exit(1);} return (I)x;}
I floordiv(__int128 x,I y){assert(y>0);return narrow(x>=0?x/y:-((-x+y-1)/y));}
int pop(int x){return __builtin_popcount((unsigned)x);}
void expand(int i,const vector<int>& priv,int index,I sign){
 if(i==(int)priv.size()){coeff[index]+=sign;return;}
 expand(i+1,priv,index,sign);
 for(int j:inc[priv[i]]){assert((index/stride[j])%(deg[j]+1)<deg[j]);expand(i+1,priv,index+stride[j],-sign);}
}
vector<I> initial(){
 inc.assign(n,{});deg.clear();stride.clear();N=1;m=masks.size();
 for(int j=0;j<m;j++){deg.push_back(pop(masks[j]));assert(deg.back()==2||deg.back()==3);stride.push_back(N);N*=deg.back()+1;for(int i=0;i<n;i++)if(masks[j]>>i&1)inc[i].push_back(j);}
 coeff.assign(N,0);vector<int> cnt(n);
 int num=0;
 for(int s=0;s<(1<<m);s++){
  fill(cnt.begin(),cnt.end(),0);int index=0;
  for(int j=0;j<m;j++)if(s>>j&1){index+=stride[j];for(int i=0;i<n;i++)if(masks[j]>>i&1)cnt[i]++;}
  bool minimal=true;
  for(int j=0;j<m;j++)if(s>>j&1){bool has=false;for(int i=0;i<n;i++)if((masks[j]>>i&1)&&cnt[i]==1)has=true;if(!has){minimal=false;break;}}
  if(!minimal)continue;num++;vector<int> priv;for(int i=0;i<n;i++)if(cnt[i]==0)priv.push_back(i);expand(0,priv,index,1);
 }
 // Bernstein conversion in each variable, integer numerator with common denominator D.
 I D=1; vector<I> b=coeff;
 for(int j=0;j<m;j++){
  int d=deg[j],s=stride[j],block=s*(d+1);I den=d==2?2:3;D*=den;
  for(int base=0;base<N;base+=block)for(int a=0;a<s;a++){
   I v[4];for(int k=0;k<=d;k++)v[k]=b[base+a+k*s];
   if(d==2){b[base+a]=2*v[0];b[base+a+s]=2*v[0]+v[1];b[base+a+2*s]=2*(v[0]+v[1]+v[2]);}
   else{b[base+a]=3*v[0];b[base+a+s]=3*v[0]+v[1];b[base+a+2*s]=3*v[0]+2*v[1]+v[2];b[base+a+3*s]=3*(v[0]+v[1]+v[2]+v[3]);}
  }
 }
 for(I& x:b)x=floordiv((__int128)x*SCALE,D);
 cerr<<"n="<<n<<" m="<<m<<" terms="<<num<<" tensor="<<N<<" denominator="<<D<<" rootmin="<<*min_element(b.begin(),b.end())<<"\n";
 return b;
}
void subdivide(const vector<I>& b,int j,vector<I>& left,vector<I>& right){
 int d=deg[j],s=stride[j],block=s*(d+1);left.resize(N);right.resize(N);
 for(int base=0;base<N;base+=block)for(int a=0;a<s;a++){
  int at=base+a;I v[4];for(int k=0;k<=d;k++)v[k]=b[at+k*s];
  left[at]=v[0];right[at+d*s]=v[d];
  for(int l=1;l<=d;l++){for(int k=0;k<=d-l;k++)v[k]=floordiv((__int128)v[k]+v[k+1],2);left[at+l*s]=v[0];right[at+(d-l)*s]=v[d-l];}
 }
}
bool rec(vector<I>& b,vector<I>& lo,vector<I>& hi,int depth){
 visited++;if(visited>node_limit){cerr<<"node limit\n";return false;}maxdepth=max(maxdepth,depth);
 for(const auto& row:inc){I sum=0;for(int j:row)sum+=lo[j];if(sum>GRID){pruned++;return true;}}
 I low=*min_element(b.begin(),b.end());
 if(low>=target){certified++;best=min(best,low);return true;}
 if(depth>=70){cerr<<"depth limit "<<low<<"\n";return false;}
 // choose variable with maximum coefficient variation, discount nearly infeasible axes?
 int jmax=-1;__int128 score=-1;
 // Use maximum difference between adjacent coefficients. This adapts to actual polynomial.
 for(int j=0;j<m;j++){
  if(hi[j]-lo[j]<=1)continue;
  int d=deg[j],s=stride[j],block=s*(d+1);__int128 diff=0;
  for(int base=0;base<N;base+=block)for(int a=0;a<s;a++)for(int k=0;k<d;k++){__int128 v=(__int128)b[base+a+k*s]-b[base+a+(k+1)*s];diff=max(diff,v>=0?v:-v);}
  // variation in this variable times degree
  __int128 sc=diff*d;
  if(sc>score){score=sc;jmax=j;}
 }
 if(jmax<0){cerr<<"grid limit\n";return false;}
 int j=jmax;I oldlo=lo[j],oldhi=hi[j],mid=(oldlo+oldhi)/2;
 vector<I> l,r;subdivide(b,j,l,r);
 hi[j]=mid;bool ok=rec(l,lo,hi,depth+1);hi[j]=oldhi;if(!ok)return false;
 lo[j]=mid;ok=rec(r,lo,hi,depth+1);lo[j]=oldlo;return ok;
}
void mixed(vector<int> ks){n=1+accumulate(ks.begin(),ks.end(),0);masks.clear();int c=0,st=1;for(int k:ks){if(!k){c|=1;continue;}c|=1<<st;for(int i=0;i<k-1;i++)masks.push_back((1<<(st+i))|(1<<(st+i+1)));masks.push_back((1<<(st+k-1))|1);st+=k;}masks.insert(masks.begin(),c);}
void rowtheta(vector<int> ls){n=accumulate(ls.begin(),ls.end(),0)-1;masks.clear();int st=2;for(int l:ls){int prev=0;for(int j=1;j<l;j++){masks.push_back((1<<prev)|(1<<st));prev=st++;}masks.push_back((1<<prev)|2);}assert(st==n);}
void run(vector<int> ks,I t,bool rows=false){if(rows)rowtheta(ks);else mixed(ks);target=t;visited=pruned=certified=0;maxdepth=0;best=INT64_MAX;auto b=initial();vector<I> lo(m,0),hi(m,GRID);bool ok=rec(b,lo,hi,0);cout<<(rows?"row-theta":"mixed-theta");for(int k:ks)cout<<" "<<k;cout<<" target="<<target<<" "<<(ok?"PASS":"FAIL")<<" nodes="<<visited<<" pruned="<<pruned<<" certified="<<certified<<" depth="<<maxdepth<<" min="<<best<<endl;if(!ok)exit(1);}
int main(){run({0,2,2},400000000);run({0,2,4},253000000);run({0,2,6},160000000);run({0,4,4},160000000);run({1,2,3},400000000,true);run({1,2,5},253000000,true);run({1,3,4},253000000,true);run({2,3,3},253000000,true);}
