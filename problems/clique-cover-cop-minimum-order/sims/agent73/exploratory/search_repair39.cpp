#define COP_KERNEL_NO_MAIN
#include "cop_kernel_search.cpp"
G cyclic39(){const int m=13;const vector<int>D={0,1,4,6};G g;g.nb.resize(39);for(int v=0;v<39;v++){g.nb[v]=((U(1)<<m)-1)<<(m*(v/m));g.label.push_back(v);g.part.push_back(v/m);}for(int i=0;i<3;i++)for(int x=0;x<m;x++)for(int d:D){int v=i*m+x,w=((i+1)%3)*m+(x+d)%m;g.nb[v]|=U(1)<<w;g.nb[w]|=U(1)<<v;}return g;}
using Matching=vector<pair<int,int>>;
vector<Matching> repairs(const G&g,int a,int b){
 vector<int>left,right;U amask=0,bmask=0;for(int v=0;v<(int)g.nb.size();v++){if(g.part[v]==a)amask|=U(1)<<v;if(g.part[v]==b)bmask|=U(1)<<v;}
 for(int v=0;v<(int)g.nb.size();v++){if(g.part[v]==a&&__builtin_popcountll(uint64_t(g.nb[v]&bmask))==3)left.push_back(v);if(g.part[v]==b&&__builtin_popcountll(uint64_t(g.nb[v]&amask))==3)right.push_back(v);}
 if(left.size()!=right.size())throw runtime_error("unbalanced deficiency");
 vector<Matching>out;do{bool ok=true;Matching edges;for(int i=0;i<(int)left.size();i++){if(g.nb[left[i]]>>right[i]&1){ok=false;break;}edges.push_back({left[i],right[i]});}if(ok)out.push_back(edges);}while(next_permutation(right.begin(),right.end()));return out;
}
void add_matching(G&g,const Matching&e){for(auto[a,b]:e){g.nb[a]|=U(1)<<b;g.nb[b]|=U(1)<<a;}}
int main(int argc,char**argv){string prefix=argc>1?argv[1]:"repair39";G base=cyclic39();uint64_t total=0;auto start=chrono::steady_clock::now();
 for(int b=0;b<13;b++)for(int c=0;c<13;c++){
  G g=erase_vertex(erase_vertex(erase_vertex(base,26+c),13+b),0);
  auto ab=repairs(g,0,1),ac=repairs(g,0,2),bc=repairs(g,1,2);
  for(auto&e:ab)for(auto&f:ac)for(auto&h:bc){G z=g;add_matching(z,e);add_matching(z,f);add_matching(z,h);total++;if(kernel(z).three){save(z,prefix+"-36.json");cout<<"FOUND deleted 0,"<<13+b<<","<<26+c<<" candidates "<<total<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;return 0;}}
  cout<<"deletion "<<b<<","<<c<<" repairs "<<ab.size()<<"*"<<ac.size()<<"*"<<bc.size()<<" cumulative "<<total<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 }
 cout<<"COMPLETE candidates "<<total<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
}
