// Exhaustive connected skew-shape ordinary descent census; exact Sturm.
#include <array>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <vector>
#include <unordered_set>
#include <gmpxx.h>
using namespace std;
using I=mpz_class;
using P=array<uint64_t,18>;
struct PH { size_t operator()(const P& p) const {size_t h=0; for(auto v:p) h=(h^v)*1099511628211ULL;return h;} };
int N, row[18], pred[18]; uint32_t full, gen=0;
vector<uint32_t> stamp(1<<22), ind(1<<22); vector<P> memo;
P one={1};
const P& go(uint32_t mask,int last){
 if(mask==full)return one;
 uint32_t key=(mask<<5)|last;
 if(stamp[key]==gen)return memo[ind[key]];
 P p={};int degree=N-__builtin_popcount(mask)-1;
 uint32_t todo=full^mask;
 while(todo){int k=__builtin_ctz(todo);todo&=todo-1;
  if((mask&pred[k])!=uint32_t(pred[k]))continue;
  const P& q=go(mask|(1u<<k),k);
  int d=last!=N && row[k]>row[last];
  for(int j=0;j<=degree;j++)p[j+d]+=q[j];
 }
 stamp[key]=gen;ind[key]=memo.size();memo.push_back(p);return memo.back();
}
P count(const vector<int>& a,const vector<int>& d){
 int n=0,s=0,prevStart=0,prevFirst=0,prevLen=0;
 for(int i=0;i<(int)a.size();i++){
  if(i)s-=d[i-1];int first=n;
  for(int j=0;j<a[i];j++,n++){
   row[n]=i;pred[n]=j?1<<(n-1):0;
   int u=s+j-prevStart;
   if(i&&u>=0&&u<prevLen)pred[n]|=1<<(prevFirst+u);
  }
  prevStart=s;prevFirst=first;prevLen=a[i];
 }
 assert(n==N);full=(1u<<N)-1;gen++;memo.clear();return go(0,N);
}
using V=vector<I>;
I absI(I x){return x<0?-x:x;}
I gcdI(I x,I y){x=absI(x);y=absI(y);while(y!=0){I r=x%y;x=y;y=r;}return x;}
void trim(V& x){while(!x.empty()&&x.back()==0)x.pop_back();}
void primitive(V& x){I g=0;for(auto& c:x){g=gcdI(g,c);if(g==1)return;}if(g>1)for(auto& c:x)c/=g;}
V rem(V a,const V& b){I lc=b.back(),ab=absI(lc);int s=lc>0?1:-1;
 while(a.size()>=b.size()){
  size_t d=a.size()-b.size();I c=a.back()*s;
  for(auto& u:a)u*=ab;
  for(size_t j=0;j<b.size();j++)a[j+d]-=c*b[j];
  trim(a);if(!a.empty())primitive(a);
 }return a;
}
array<int,3> roots(const P& p){
 int lo=0,hi=N-1;while(lo<=hi&&p[lo]==0)lo++;while(hi>=lo&&p[hi]==0)hi--;
 assert(lo<=hi);int degree=hi-lo;if(!degree)return {0,0,0};
 V a,b;for(int j=lo;j<=hi;j++)a.push_back(p[j]);for(int j=1;j<=degree;j++)b.push_back(a[j]*j);
 primitive(a);primitive(b);
 int pos=0,neg=0,lastp=0,lastn=0;
 auto signs=[&](const V& q){int s=q.back()>0?1:-1,t=(q.size()%2)?s:-s;
  if(lastp)pos+=lastp!=s;if(lastn)neg+=lastn!=t;lastp=s;lastn=t;};
 signs(a);signs(b);
 while(true){V c=rem(a,b);if(c.empty())break;for(auto& v:c)v=-v;signs(c);a=move(b);b=move(c);}
 return {neg-pos,degree-(int)b.size()+1,degree};
}
uint64_t shapes, failures;unordered_set<P,PH> good,bad;
void check(const vector<int>& a,const vector<int>& d){
 shapes++;P p=count(a,d);int k=0;while(k<N&&p[k]==0)k++;
 assert(k<N);P q={};for(int j=k;j<N;j++)q[j-k]=p[j];
 if(good.count(q))return;
 auto r=roots(q);
 if(r[0]==r[1]){good.insert(q);return;}
 failures++;bad.insert(q);
 cout<<"FAIL n="<<N<<" rows=";for(int v:a)cout<<v<<",";cout<<" offsets=";for(int v:d)cout<<v<<",";
 cout<<" roots="<<r[0]<<"/"<<r[1]<<" deg="<<r[2]<<" W=";for(int j=0;j<N;j++)cout<<p[j]<<",";cout<<"\n";
}
void enumerate(int left,vector<int>& a,vector<int>& d){
 if(!left){check(a,d);return;}
 for(int b=1;b<=left;b++){
  if(a.empty()){a.push_back(b);enumerate(left-b,a,d);a.pop_back();}
  else {int prev=a.back();a.push_back(b);for(int x=max(0,b-prev);x<b;x++){d.push_back(x);enumerate(left-b,a,d);d.pop_back();}a.pop_back();}
 }
}
int main(int argc,char**argv){int maxn=argc>1?stoi(argv[1]):17;assert(maxn>=1&&maxn<=17); int minn=argc>2?stoi(argv[2]):1, alo=argc>3?stoi(argv[3]):1, ahi=argc>4?stoi(argv[4]):17;
 memo.reserve(4096);
 for(N=minn;N<=maxn;N++){
  shapes=failures=0;good.clear();bad.clear();vector<int>a,d;for(int z=alo;z<=min(ahi,N);z++){a.push_back(z);enumerate(N-z,a,d);a.pop_back();}
  cout<<"N="<<N<<" first-row="<<alo<<":"<<ahi<<" shapes="<<shapes<<" unique_good="<<good.size()<<" fail_shapes="<<failures<<" unique_bad="<<bad.size()<<endl;
 }
}
