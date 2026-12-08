// Independent certificate producer. Only exact certificate checks are trusted.
#include <array>
#include <vector>
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <tuple>
using I=int64_t;
using V=std::array<I,6>;
struct W{I q;V c;};
struct B{V lo{},hi{};};
struct Node{int tag; I a,b,c,d;};
int H,m;V w;
I target;
std::vector<W> wit;
std::vector<Node> tree;
std::vector<W> used;
std::map<std::pair<I,V>,int> lookup;
I pos(I a){return std::max<I>(0,a);}
I dot(V a){I s=0;for(int i=0;i<m;i++)s+=a[i]*w[i];return s;}
bool impossible(B b){I s=0;for(int i=m-1;i>=0;i--){s+=w[i]*b.lo[i];if(i>0&&s>=w[i-1])return true;}return s>=target;}
std::pair<I,I> budgets(W a,V v){I p=0,n=0;for(int i=0;i<m;i++){I e=a.q*v[i]+a.c[i];p+=pos(e);n+=pos(-e);}return {p,n};}
void generate(int k,I q,V c,const B& root,const std::vector<V>& rows){
 if(k>=m-1){auto [p,n1]=budgets({q,c},root.lo);auto [p1,n]=budgets({q,c},root.hi);if(p<=H&&n<=H-q&&c[0]>=-q){assert(dot(c)==0);wit.push_back({q,c});}return;}
 // k is the descending index of a carry's leading coefficient. Since
 // later carries do not change coordinates 0..k, partial budget pruning.
 for(I z=-8;z<=8;z++){
  V t=c;for(int i=k;i<m;i++)t[i]+=z*rows[k][i];
  I p=0,n=0;for(int i=0;i<=k&&i<m;i++){p+=pos(q*root.lo[i]+t[i]);n+=pos(-q*root.hi[i]-t[i]);}
  if(p<=H&&n<=H-q)generate(k+1,q,t,root,rows);
 }
}
int leaf(W a){auto key=std::make_pair(a.q,a.c);auto [it,neww]=lookup.emplace(key,int(used.size()));if(neww)used.push_back(a);int index=tree.size();tree.push_back({1,it->second,0,0,0});return index;}
int cover(B b,const std::vector<int>& ids){
 if(impossible(b)){int index=tree.size();tree.push_back({0,0,0,0,0});return index;}
 std::vector<int> possible;
 int best=-1;I bestslack=-1;
 for(int j:ids){auto a=wit[j];auto [pmin,nmax]=budgets(a,b.lo);auto [pmax,nmin]=budgets(a,b.hi);if(pmax<=H&&nmax<=H-a.q){I slack=std::min(H-pmax,H-a.q-nmax);if(slack>bestslack){bestslack=slack;best=j;}}else if(pmin<=H&&nmin<=H-a.q)possible.push_back(j);}
 if(best>=0)return leaf(wit[best]);
 if(possible.empty()){std::cerr<<"hole at "<<dot(b.lo)<<" target "<<target<<"\n";std::abort();}
 // Instead of largest-span bisection, minimize the number of witnesses
 // surviving the two children among candidate cuts. This is just a hint.
 int axis=-1;I cut=0,score=INT64_MAX;
 for(int i=0;i<m;i++)if(b.lo[i]<b.hi[i]){
  I t=(b.lo[i]+b.hi[i])/2;
  I s=-(b.hi[i]-b.lo[i]);
  if(s<score){score=s;axis=i;cut=t;}
 }
 if(axis<0){std::cerr<<"uncovered singleton at "<<dot(b.lo)<<"\n";std::abort();}
 B l=b,r=b;l.hi[axis]=cut;r.lo[axis]=cut+1;
 int a=cover(l,possible),c=cover(r,possible),idx=tree.size();tree.push_back({2,axis,cut,a,c});return idx;
}
void printV(V v){std::cout<<"[";for(int i=0;i<m;i++){if(i)std::cout<<",";std::cout<<v[i];}std::cout<<"]";}
void run(int h,const std::vector<I>& a,int step,int layer){H=h;m=step;target=a[step];for(int i=0;i<m;i++)w[i]=a[step-1-i];wit.clear();tree.clear();used.clear();lookup.clear();
 B root;root.lo[0]=root.hi[0]=target/w[0]-1+layer;for(int i=1;i<m;i++)root.hi[i]=(w[i-1]-1)/w[i];
 std::vector<V> rows;for(int j=0;j<m-1;j++){V r{};r[j]=1;I x=w[j];for(int i=j+1;i<m;i++){r[i]=-x/w[i];x%=w[i];}assert(x==0&&dot(r)==0);rows.push_back(r);}
 for(I q=1;q<=std::min(3,H);q++)generate(0,q,{},root,rows);
 std::vector<int> ids(wit.size());std::iota(ids.begin(),ids.end(),0);
 int id=cover(root,ids);assert(id==(int)tree.size()-1);
 std::cerr<<"h="<<h<<" step="<<step+1<<" layer="<<layer<<" m="<<m<<" candidates="<<wit.size()<<" witnesses="<<used.size()<<" nodes="<<tree.size()<<"\n";
 std::cout<<"-- h "<<h<<", next index "<<step+1<<"\ndef data"<<h<<"_"<<step+1<<"_"<<layer<<" : Array (Int × List Int) := #[\n";for(size_t i=0;i<used.size();i++){if(i)std::cout<<",\n";std::cout<<"("<<used[i].q<<",";printV(used[i].c);std::cout<<")";}std::cout<<"]\n";
 std::cout<<"def tree"<<h<<"_"<<step+1<<"_"<<layer<<" : Array Node := #[\n";for(size_t i=0;i<tree.size();i++){if(i)std::cout<<",\n";auto n=tree[i];if(n.tag==0)std::cout<<".invalid";else if(n.tag==1)std::cout<<".witness "<<n.a;else std::cout<<".branch "<<n.a<<" "<<n.b<<" "<<n.c<<" "<<n.d;}std::cout<<"]\n";
}
int main(int argc,char**argv){std::vector<I>a{1,312,97033,15185664,3148494648,520768198705,62232351390997},b{1,313,97657,15283477,3184057709,529508359361,61641902683550};if(argc>1){int h=atoi(argv[1]);int step=atoi(argv[2]);run(h,h==311?a:b,step,atoi(argv[3]));}else for(int h:{311,312})for(int step=1;step<=6;step++)for(int l=0;l<=1;l++)run(h,h==311?a:b,step,l);}
