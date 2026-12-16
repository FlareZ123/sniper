#define main bounded_search_main
#include "bounded_shellability_search.cpp"
#undef main
#include <string>

// Independent permutation oracle, used exhaustively at order six and on
// deterministic samples at orders seven/eight. It does not call refine/canon.
uint64_t brute_code(const Graph&g){
  array<int,MAXN> p{};iota(p.begin(),p.end(),0);uint64_t best=~uint64_t(0);
  do{uint64_t c=0;for(int i=1;i<g.n;i++)for(int j=0;j<i;j++)
    c=(c<<1)|((g.a[p[i]]>>p[j])&1);best=min(best,c);
  }while(next_permutation(p.begin(),p.begin()+g.n));return best;
}
bool independent_connected(const Graph&g){
  Mask reached=1;for(int k=0;k<g.n;k++){Mask next=reached;
    for(int i=0;i<g.n;i++)if(reached&(1u<<i))next|=g.a[i];reached=next;}
  return reached==g.all();
}
bool independent_admissible(const Graph&g){
  for(int i=0;i<g.n;i++)if(pop(g.a[i])>DIM)return false;
  for(Mask q=0;q<=g.all();q++)if(pop(q)==DIM-1){bool clique=true;
    for(int i=0;i<g.n;i++)if(q&(1u<<i))for(int j=i+1;j<g.n;j++)
      if((q&(1u<<j))&&!(g.a[i]&(1u<<j)))clique=false;
    if(clique)return false;}
  return independent_connected(g);
}
vector<Code> read_codes(string folder,int n){
  ifstream f(folder+"/graphs"+to_string(n)+".bin",ios::binary);
  if(!f)throw runtime_error("Missing generated graph file");
  vector<Code> out;Code c;while(f.read((char*)&c,sizeof c))out.push_back(c);
  if(!f.eof()||f.gcount()!=0)throw runtime_error("Malformed graph file");return out;
}
int main(int argc,char**argv){
  string folder=argc>1?argv[1]:".";set<uint64_t> expected,observed;
  uint64_t labeled=0;
  for(uint64_t c=0;c<(1u<<15);c++){Graph g=decode(6,c);
    if(independent_admissible(g)){labeled++;expected.insert(brute_code(g));}}
  auto gen=read_codes(folder,6);for(Code c:gen){Graph g=decode(6,c);
    if(!independent_admissible(g))throw runtime_error("Inadmissible generated graph");
    observed.insert(brute_code(g));}
  if(expected!=observed||observed.size()!=gen.size())throw runtime_error("Order-six completeness/uniqueness failure");
  mt19937 rng(670013);int tests=0;
  for(int n:{7,8}){auto xs=read_codes(folder,n);set<uint64_t> samples;
    for(int j=0;j<20;j++){size_t ix=(uint64_t(j)*xs.size())/20;
      Graph g=decode(n,xs[ix]);if(!independent_admissible(g))throw runtime_error("Sample inadmissible");
      if(!samples.insert(brute_code(g)).second)throw runtime_error("Oracle duplicate sampled class");
      for(int rep=0;rep<30;rep++){array<int,MAXN> p{};iota(p.begin(),p.end(),0);shuffle(p.begin(),p.begin()+n,rng);
        Graph h{n};for(int a=0;a<n;a++)for(int b=0;b<n;b++)if(g.a[p[a]]&(1u<<p[b]))h.a[a]|=1u<<b;
        if(canon(h)!=canon(g))throw runtime_error("Canonical relabeling failure");tests++;}
    }
  }
  cout<<"DIM="<<DIM<<" labeled_order6="<<labeled<<" oracle_classes="<<expected.size()
      <<" generated_order6="<<gen.size()<<" exact_sets_equal=PASS order7_8_oracle_samples=40 canonical_relabelings="<<tests<<" PASS\n";
}
