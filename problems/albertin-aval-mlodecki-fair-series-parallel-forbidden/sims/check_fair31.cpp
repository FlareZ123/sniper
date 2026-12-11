// Exhaustive independently coded checker for all cover decorations of
// transitive forward orders on n<=6. No labeling restriction is imposed.
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <utility>
#include <vector>
using namespace std;
using Mask=unsigned;
int n; Mask full; array<Mask,6> up,down,strict_up;
array<bool,64> cv,hasN,mixed,fair;
vector<pair<int,int>> pairs,covers;
bool less_(int a,int b){return up[a]>>b&1u;}
bool inc(int a,int b){return a!=b&&!less_(a,b)&&!less_(b,a);}
bool cover(int a,int b,Mask S){return less_(a,b)&&!(up[a]&down[b]&S);}
bool mark(int a,int b){return strict_up[a]>>b&1u;}
bool inside(int a,Mask S){return S>>a&1u;}
bool inducedN(int a,int b,int c,int d){return less_(a,b)&&less_(c,b)&&less_(c,d)&&inc(a,c)&&inc(a,d)&&inc(b,d);}
bool forbiddenN(Mask S){for(int a=0;a<n;a++)if(inside(a,S))for(int b=0;b<n;b++)if(inside(b,S))for(int c=0;c<n;c++)if(inside(c,S))for(int d=0;d<n;d++)if(inside(d,S)&&inducedN(a,b,c,d))return true;return false;}
bool mixedFork(Mask S){for(int a=0;a<n;a++)if(inside(a,S))for(int b=0;b<n;b++)if(inside(b,S))for(int c=b+1;c<n;c++)if(inside(c,S)){
  if(cover(a,b,S)&&cover(a,c,S)&&mark(a,b)!=mark(a,c))return true;
  if(cover(b,a,S)&&cover(c,a,S)&&mark(b,a)!=mark(c,a))return true;
}return false;}
bool convex(Mask S){for(int a=0;a<n;a++)if(inside(a,S))for(int b=0;b<n;b++)if(inside(b,S))if((up[a]&down[b])&~S)return false;return true;}
// Check the recursive definition without using the local obstructions.
bool decomposition(Mask S,Mask A,Mask B){
 bool par=true,ser=true;int color=-1;
 for(int a=0;a<n;a++)if(inside(a,A))for(int b=0;b<n;b++)if(inside(b,B)){
   if(!inc(a,b))par=false;
   if(!less_(a,b))ser=false;
   if(cover(a,b,S)){int q=mark(a,b);if(color!=-1&&q!=color)ser=false; color=q;}
 }
 return par||ser;
}
bool expectedMinimal(){
 if(n==3)return mixed[full];
 if(n<4)return false;
 for(int a=0;a<n;a++)for(int b=0;b<n;b++)for(int c=0;c<n;c++)for(int d=0;d<n;d++)if(inducedN(a,b,c,d)){
   Mask I=full^((1u<<a)|(1u<<d));
   if(!fair[I]||up[a]!=(1u<<b)||down[a]||down[d]!=(1u<<c)||up[d])continue;
   bool ok=true;
   for(int x=0;x<n;x++)if(inside(x,I)){
     if(x!=c&&!less_(c,x))ok=false;
     if(x!=b&&!less_(x,b))ok=false;
     if(cover(x,b,I)&&mark(x,b)!=mark(a,b))ok=false;
     if(cover(c,x,I)&&mark(c,x)!=mark(c,d))ok=false;
   }
   if(ok)return true;
 }
 return false;
}
int main(int argc,char**argv){int limit=argc>1?atoi(argv[1]):6;assert(limit<=6);
 for(n=1;n<=limit;n++){
  full=(1u<<n)-1;pairs.clear();for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)pairs.emplace_back(a,b);
  uint64_t orders=0,decorations=0,checks=0,minimals=0,forks=0,winged=0;
  for(Mask R=0;R<(1u<<pairs.size());R++){
   up.fill(0);down.fill(0);for(unsigned j=0;j<pairs.size();j++)if(R>>j&1u){auto[a,b]=pairs[j];up[a]|=1u<<b;down[b]|=1u<<a;}
   bool trans=true;for(int a=0;a<n;a++)for(int b=a+1;b<n;b++)if(less_(a,b)&&(up[b]&~up[a]))trans=false;
   if(!trans)continue;++orders;
   covers.clear();for(auto[a,b]:pairs)if(cover(a,b,full))covers.emplace_back(a,b);
   for(Mask S=0;S<=full;S++){cv[S]=convex(S);hasN[S]=forbiddenN(S);}
   for(Mask M=0;M<(1u<<covers.size());M++){
    ++decorations;strict_up.fill(0);for(unsigned j=0;j<covers.size();j++)if(M>>j&1u){auto[a,b]=covers[j];strict_up[a]|=1u<<b;}
    fair[0]=true;mixed[0]=false;
    for(Mask S=1;S<=full;S++){
     fair[S]=!(S&(S-1));
     for(Mask A=(S-1)&S;A&&!fair[S];A=(A-1)&S){Mask B=S^A;if(fair[A]&&fair[B]&&decomposition(S,A,B))fair[S]=true;}
     mixed[S]=mixedFork(S);
     if(cv[S]){++checks;if(fair[S]!=( !hasN[S]&&!mixed[S])){cerr<<"local characterization mismatch n="<<n<<" R="<<R<<" M="<<M<<" S="<<S<<endl;return 1;}}
    }
    bool minimal=!fair[full];for(Mask S=1;S<full;S++)if(cv[S]&&!fair[S])minimal=false;
    if(minimal!=expectedMinimal()){cerr<<"minimal obstruction mismatch n="<<n<<" R="<<R<<" M="<<M<<endl;return 1;}
    if(minimal){++minimals;if(n==3)++forks;else ++winged;}
   }
  }
  cout<<"n="<<n<<" orders="<<orders<<" decorations="<<decorations<<" convex_checks="<<checks<<" minimal="<<minimals<<" mixed_forks="<<forks<<" winged_intervals="<<winged<<endl;
 }
}
