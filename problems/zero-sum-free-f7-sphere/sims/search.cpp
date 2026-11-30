#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <chrono>
#include <vector>
using U=uint64_t;
struct Pt{int x,y,z;};
struct Bits{
 U p[7]{};
 bool has(Pt v)const{return (p[v.x]>>(8*v.y+v.z))&1;}
 Bits add(Pt v)const{
  Bits r=*this;
  U zlo=0,zhi=0;
  for(int j=0;j<7;j++){zlo|=((U(1)<<(7-v.z))-1)<<(8*j);zhi|=((U(1)<<7)-1-((U(1)<<(7-v.z))-1))<<(8*j);}
  for(int i=0;i<7;i++){
   U t=p[i]; if(v.z)t=((t&zlo)<<v.z)|((t&zhi)>>(7-v.z));
   if(v.y)t=((t<<(8*v.y))&((U(1)<<56)-1))|(t>>(8*(7-v.y)));
   r.p[(i+v.x)%7]|=t;
  }
  return r;
 }
};
std::vector<Pt> pts,neg; U nodes[43]{},leaves=0; std::vector<int> stack;int target=14,maxdepth=0;bool found=false;
void dfs(Bits const&S,U avail){
 int d=stack.size(); nodes[d]++;
 if(d>maxdepth){maxdepth=d;std::cerr<<"MAX "<<d<<" nodes "<<nodes[d]<<"\n";}
 if(d==target){found=true;for(int i:stack)std::cout<<pts[i].x<<","<<pts[i].y<<","<<pts[i].z<<" ";std::cout<<"\n";return;}
 U keep=0;
 for(U m=avail;m;m&=m-1){int i=__builtin_ctzll(m);if(!S.has(neg[i]))keep|=U(1)<<i;}
 while(__builtin_popcountll(keep)>=target-d){
  int i=__builtin_ctzll(keep);keep&=keep-1;
  stack.push_back(i);dfs(S.add(pts[i]),keep);stack.pop_back();
 }
}
int main(int argc,char**argv){
 if(argc>1)target=atoi(argv[1]);assert(target>=1&&target<=42);
 for(int x=0;x<7;x++)for(int y=0;y<7;y++)for(int z=0;z<7;z++)if((x*x+y*y+z*z)%7==1&&!(x==0&&y==0&&z==1))pts.push_back({x,y,z});
 pts.insert(pts.begin(),{0,0,1}); assert(pts.size()==42);
 for(auto p:pts)neg.push_back({(7-p.x)%7,(7-p.y)%7,(7-p.z)%7});
 Bits s;s.p[0]=1;s=s.add(pts[0]);stack={0};
 U avail=((U(1)<<pts.size())-1)^1;
 auto t=std::chrono::steady_clock::now();dfs(s,avail);
 for(int i=0;i<=target;i++)std::cout<<i<<" "<<nodes[i]<<"\n";
 std::cout<<"FOUND "<<found<<" seconds "<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t).count()<<"\n";
}
