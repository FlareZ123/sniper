#include <algorithm>
#include <array>
#include <cstdint>
#include <iostream>
#include <map>
#include <set>
#include <tuple>
#include <vector>
using namespace std;
constexpr int N=6, M=15;
using Mask=uint32_t;
const vector<pair<int,int>> edges=[](){vector<pair<int,int>> v;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++)v.push_back({i,j});return v;}();
int edge_index(int a,int b){if(a>b)swap(a,b);int q=0;for(int r=0;r<a;r++)q+=N-1-r;return q+b-a-1;}
Mask canonical(Mask m){array<int,N> p={0,1,2,3,4,5};Mask best=(1u<<M)-1;do{Mask q=0;int k=0;for(int i=0;i<N;i++)for(int j=i+1;j<N;j++,k++)if(m>>edge_index(p[i],p[j])&1)q|=1u<<k;best=min(best,q);}while(next_permutation(p.begin(),p.end()));return best;}
array<int,N> degrees(Mask m){array<int,N>d{};for(int e=0;e<M;e++)if(m>>e&1){auto [a,b]=edges[e];d[a]++;d[b]++;}return d;}
int main(){
  uint64_t total=1;for(int i=0;i<M;i++)total*=3;
  set<Mask> one_error_targets, exact_targets;
  map<Mask,tuple<Mask,Mask,Mask,int,int>> witness;
  map<Mask,tuple<Mask,Mask,Mask>> exact_witness;
  for(uint64_t code=0;code<total;code++){
    uint64_t z=code;array<Mask,N>B{},C{};Mask bm=0,cm=0;
    for(int e=0;e<M;e++){int s=z%3;z/=3;auto [i,j]=edges[e];if(s==1){B[i]|=1u<<j;B[j]|=1u<<i;bm|=1u<<e;}else if(s==2){C[i]|=1u<<j;C[j]|=1u<<i;cm|=1u<<e;}}
    int P[N][N]{};for(int i=0;i<N;i++)for(int j=0;j<N;j++)P[i][j]=__builtin_popcount((unsigned)(B[i]&C[j]));
    Mask exact=0;bool exact_ok=true;
    for(int e=0;e<M;e++){auto [i,j]=edges[e];if(P[i][j]!=P[j][i]||(P[i][j]!=0&&P[i][j]!=1)){exact_ok=false;break;}if(P[i][j])exact|=1u<<e;}
    if(exact_ok){auto d=degrees(exact);if(*min_element(d.begin(),d.end())==0){exact_targets.insert(exact);Mask key=canonical(exact);if(!exact_witness.count(key))exact_witness[key]={exact,bm,cm};}}
    for(int ex=0;ex<M;ex++){
      auto [u,v]=edges[ex];int x=P[u][v],y=P[v][u];int opts[2],no=0;
      for(int bit=0;bit<=1;bit++)if((x==bit)!=(y==bit))opts[no++]=bit;
      if(!no)continue;
      Mask base=0;bool ok=true;
      for(int e=0;e<M;e++)if(e!=ex){auto [a,b]=edges[e];if(P[a][b]!=P[b][a]||(P[a][b]!=0&&P[a][b]!=1)){ok=false;break;}if(P[a][b])base|=1u<<e;}
      if(!ok)continue;
      for(int oi=0;oi<no;oi++){
        Mask target=base|(opts[oi]?(1u<<ex):0);auto d=degrees(target);if(*min_element(d.begin(),d.end())!=0)continue;
        one_error_targets.insert(target);Mask key=canonical(target);
        if(!witness.count(key))witness[key]={target,bm,cm,ex,opts[oi]};
      }
    }
  }
  map<Mask,int> exact_class_count,one_class_count;
  for(Mask m:exact_targets)exact_class_count[canonical(m)]++;
  for(Mask m:one_error_targets)one_class_count[canonical(m)]++;
  int intersection=0;for(Mask m:one_error_targets)if(exact_targets.count(m))intersection++;
  cout<<"edge_colourings="<<total<<"\nexact_labelled_isolate_targets="<<exact_targets.size()<<"\none_error_labelled_isolate_targets="<<one_error_targets.size()<<"\nintersection="<<intersection<<"\n";
  cout<<"classes (canonical-mask, one-error-labelled-count, exact-labelled-count, target-mask, B-mask, C-mask, exceptional-edge-index, target-bit, degree-sequence):\n";
  for(auto [key,count]:one_class_count){auto [target,bm,cm,ex,bit]=witness.at(key);auto d=degrees(key);sort(d.begin(),d.end());cout<<key<<","<<count<<","<<(exact_class_count.count(key)?exact_class_count.at(key):0)<<","<<target<<","<<bm<<","<<cm<<","<<ex<<","<<bit<<",[";for(int i=0;i<N;i++)cout<<(i?" ":"")<<d[i];cout<<"]\n";}
  cout<<"exact classes: ";for(auto [k,v]:exact_class_count)if(v>0)cout<<k<<":"<<v<<" ";cout<<"\n";
  cout<<"exact witnesses (canonical-mask,target-mask,B-mask,C-mask):\n";for(auto [k,v]:exact_witness){auto [t,b,c]=v;if(one_class_count.count(k))cout<<k<<","<<t<<","<<b<<","<<c<<"\n";}
  cout<<"all_one_error_isomorphism_classes="<<one_class_count.size()<<" exact_isomorphism_classes="<<exact_class_count.size()<<"\n";
}
