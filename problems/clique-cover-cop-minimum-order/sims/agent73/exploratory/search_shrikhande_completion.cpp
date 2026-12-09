#define COP_KERNEL_NO_MAIN
#include "cop_kernel_search.cpp"
int main(int argc,char**argv){
 string prefix=argc>1?argv[1]:"shrikhande-completion";
 G base;base.nb.resize(16);U full=(U(1)<<16)-1;
 for(int v=0;v<16;v++){
  int x=v/4,y=v%4;base.nb[v]=full;base.label.push_back(v);base.part.push_back(0);
  for(auto[dx,dy]:array<pair<int,int>,6>{pair{1,0},pair{3,0},pair{0,1},pair{0,3},pair{1,1},pair{3,3}}){int w=4*((x+dx)%4)+(y+dy)%4;base.nb[v]&=~(U(1)<<w);}
 }
 if(!kernel(base).three)throw runtime_error("complement Shrikhande baseline failed");
 auto start=chrono::steady_clock::now();uint64_t cases=0,dominated=0,hard=0;array<uint64_t,49>by_added{},hard_by_added{};bool found=false;
 array<U,3>parts{};array<int,3>sizes{};vector<int>color(16);
 auto rec=[&](auto&&self,int v,int used)->void{
  if(found)return;
  for(int p=0;p<3;p++)if(sizes[p]+16-v<4)return;
  if(v==16){
   if(used!=3)return;cases++;G g=base;g.part=color;int added=0;
   for(int a=0;a<16;a++){added+=__builtin_popcountll((uint64_t)(parts[color[a]]&~g.nb[a]));g.nb[a]|=parts[color[a]];}
   added/=2;by_added[added]++;
   bool dom=false;for(int a=0;a<16&&!dom;a++)for(int b=a;b<16;b++)if((g.nb[a]|g.nb[b])==full){dom=true;break;}
   if(dom)dominated++;else{hard++;hard_by_added[added]++;if(kernel(g).three){save(g,prefix+"-16.json");found=true;cout<<"FOUND cases "<<cases<<" added_edges "<<added<<" colors ";for(int c:color)cout<<c;cout<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;return;}}
   if(cases%1000000==0)cout<<"progress cases "<<cases<<" dominated "<<dominated<<" exact_oracle "<<hard<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
   return;
  }
  for(int p=0;p<min(3,used+1);p++){color[v]=p;parts[p]|=U(1)<<v;sizes[p]++;self(self,v+1,max(used,p+1));sizes[p]--;parts[p]&=~(U(1)<<v);}
 };
 rec(rec,0,0);
 cout<<"{\"complete\":"<<(found?"false":"true")<<",\"partitions\":"<<cases<<",\"dominating_pair\":"<<dominated<<",\"exact_two_cop_oracle\":"<<hard<<",\"by_edges_added\":[";
 for(int i=0;i<49;i++){if(i)cout<<",";cout<<by_added[i];}cout<<"],\"non_dominated_by_edges_added\":[";for(int i=0;i<49;i++){if(i)cout<<",";cout<<hard_by_added[i];}cout<<"],\"seconds\":"<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"}"<<endl;
}
