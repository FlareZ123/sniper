// Exact finite-state prefix test. A nonempty first slice of a K-layer
// prefix must be reachable and co-reachable in the synchronized automaton.
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <queue>
#include <unordered_map>
#include <vector>
using U=uint64_t;using W=__uint128_t;
struct WHash{size_t operator()(W x)const{U a=U(x),b=U(x>>64);auto mix=[](U x){x^=x>>30;x*=0xbf58476d1ce4e5b9ULL;x^=x>>27;x*=0x94d049bb133111ebULL;return x^(x>>31);};return mix(a)^mix(b+0x9e3779b97f4a7c15ULL);}};
struct Edge{int dst,r;};
struct Planar{
 int w,b,mask;std::vector<std::vector<Edge>>G;
 Planar(int width,int delay):w(width),b(delay),mask((1<<w)-1){assert(w*(b+1)<64);std::vector<int>rows;
 for(int r=0;r<=mask;++r){bool ok=true;for(int i=0;i<w;){if(!(r>>i&1)){++i;continue;}if(i+1==w||!(r>>(i+1)&1)){ok=false;break;}i+=2;}if(ok)rows.push_back(r);}
 std::vector<U>S;std::unordered_map<U,int>id;
 auto ins=[&](U k){auto it=id.find(k);if(it!=id.end())return it->second;int i=S.size();id[k]=i;S.push_back(k);G.emplace_back();return i;};
 ins(0);U tailmask=(U(1)<<(w*(b-1)))-1;
 for(int i=0;i<(int)S.size();++i){U st=S[i];int a=st&mask,d=(st>>w)&mask;for(int r:rows)if(!((a|d)&~r)&&!((r&~d)>>(w-1)&1)){U queue=((st>>(2*w))&tailmask)|(U((r^d)<<1)<<(w*(b-1)));int j=ins(U(r^a)|(queue<<w));G[i].push_back({j,r});}}
 std::vector<std::vector<int>>rev(S.size());for(int i=0;i<(int)S.size();++i)for(auto e:G[i])rev[e.dst].push_back(i);
 std::vector<int>map(S.size(),-1);map[0]=0;std::queue<int>q;q.push(0);int n=1;while(!q.empty()){int i=q.front();q.pop();for(int j:rev[i])if(map[j]<0)map[j]=n++,q.push(j);}
 std::vector<std::vector<Edge>>H(n);for(int i=0;i<(int)S.size();++i)if(map[i]>=0)for(auto e:G[i])if(map[e.dst]>=0)H[map[i]].push_back({map[e.dst],e.r});G=std::move(H);
 std::cerr<<"width "<<w<<" b "<<b<<" planar reached "<<S.size()<<" live "<<G.size()<<"\n";
 }
};
struct Node{W state;uint32_t prev;U rows;};
struct Search{
 int w,b,c,K,B,mask,sm,flagbit;W flag;Planar P;std::vector<Node>nodes;std::unordered_map<W,uint32_t,WHash>id;
 uint64_t cap;bool found=false;int goal=-1;uint64_t edges=0;
 Search(int width,int b0,int c0,int k,U C):w(width),b(b0),c(c0),K(k),mask((1<<width)-1),P(width,b0),cap(C){B=0;while((1<<B)<(int)P.G.size())++B;sm=(1<<B)-1;flagbit=B*K+w*c*(K-1);assert(flagbit<128&&w*K<64&&w*c<64);flag=W(1)<<flagbit;}
 void gen(W cur,int j,int stra,W dst,U rows,uint32_t src){
  if(found)return;
  if(j==K){++edges;auto [it,neww]=id.emplace(dst,nodes.size());if(neww){nodes.push_back({dst,src,rows});if(dst==flag){found=true;goal=it->second;}}return;}
  int st=cur>>(B*j)&sm;int diag=j?(cur>>(B*K+w*c*(j-1))&mask):0;
  for(auto e:P.G[st])if(!((stra|diag)&~e.r)){
   W t=dst|(W(e.dst)<<(B*j));if(j+1<K){int shift=B*K+w*c*j;W queue=(cur>>(shift+w))&((W(1)<<(w*(c-1)))-1);queue|=W(e.r^diag)<<(w*(c-1));t|=queue<<shift;}
   if(j==0&&e.r)t|=flag;gen(cur,j+1,e.r^stra,t,rows|(U(e.r)<<(w*j)),src);
  }
 }
 void run(){nodes.push_back({0,0,0});id[0]=0;for(uint32_t i=0;i<nodes.size()&&!found;++i){if(nodes.size()>cap){std::cout<<"CAP "<<i<<' '<<nodes.size()<<"\n";return;}W cur=nodes[i].state;gen(cur,0,0,cur&flag,0,i);if((i&262143)==262143)std::cerr<<"processed "<<i<<" states "<<nodes.size()<<"\n";}
  if(!found){std::cout<<"EXCLUDED "<<w<<' '<<b<<' '<<c<<' '<<K<<' '<<nodes.size()<<' '<<edges<<"\n";return;}
  std::cout<<"PREFIX "<<w<<' '<<b<<' '<<c<<' '<<K<<' '<<nodes.size()<<' '<<edges<<"\n";std::vector<U>r;for(int i=goal;i;i=nodes[i].prev)r.push_back(nodes[i].rows);std::reverse(r.begin(),r.end());for(U a:r){for(int j=0;j<K;++j)std::cout<<((a>>(w*j))&mask)<<' ';std::cout<<'\n';}
 }
};
int main(int argc,char**argv){Search s(std::atoi(argv[1]),std::atoi(argv[2]),std::atoi(argv[3]),std::atoi(argv[4]),argc>5?std::strtoull(argv[5],nullptr,10):10000000);s.run();}
