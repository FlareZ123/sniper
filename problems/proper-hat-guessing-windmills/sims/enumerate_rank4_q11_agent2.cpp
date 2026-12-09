#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <fstream>
#include <limits>
#include <unordered_set>
#include <vector>
using U=uint64_t; using M=uint16_t;
int pc(M x){return __builtin_popcount(unsigned(x));}
int first(M x){return __builtin_ctz(unsigned(x));}
struct Graph {
 int n; std::array<M,11> adj{};
 Graph(int n,U c):n(n){int k=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++,k++)if(c>>k&1){adj[i]|=M(1)<<j;adj[j]|=M(1)<<i;}}
 U code(const std::vector<M>& p)const{U c=0;int k=0;for(int j=1;j<n;j++)for(int i=0;i<j;i++,k++)if(adj[first(p[j])]&p[i])c|=U(1)<<k;return c;}
 bool refine(std::vector<M>& p)const{bool changed=false;while(true){std::vector<M> z;z.reserve(n);for(M cell:p){if(pc(cell)==1){z.push_back(cell);continue;}std::array<std::pair<U,M>,11> keys;int k=0;for(M x=cell;x;x&=x-1){int v=first(x);U h=0;for(M c:p)h=(h<<4)|pc(adj[v]&c);keys[k++]={h,M(1u<<v)};}std::sort(keys.begin(),keys.begin()+k,[](auto x,auto y){return x.first<y.first;});for(int i=0;i<k;){int j=i+1;M c=keys[i].second;while(j<k&&keys[j].first==keys[i].first){c|=keys[j].second;j++;}z.push_back(c);i=j;}}if(z.size()==p.size())return changed;p.swap(z);changed=true;}}
 U rec(std::vector<M> p)const{refine(p);if((int)p.size()==n)return code(p);int j=-1,sz=12;for(int i=0;i<(int)p.size();i++){int s=pc(p[i]);if(s>1&&s<sz){j=i;sz=s;}}assert(j>=0);U best=std::numeric_limits<U>::max();M tried=0,cell=p[j];for(M x=cell;x;x&=x-1){int v=first(x);M b=M(1)<<v;bool twin=false;for(M y=tried;y;y&=y-1){int w=first(y);if(((adj[v]^adj[w])&~(b|(M(1)<<w)))==0){twin=true;break;}}if(twin)continue;tried|=b;auto q=p;q[j]=b;q.insert(q.begin()+j+1,cell^b);best=std::min(best,rec(std::move(q)));}return best;}
 U canon()const{std::array<M,11> cells{};for(int v=0;v<n;v++)cells[pc(adj[v])]|=M(1)<<v;std::vector<M> p;for(M c:cells)if(c)p.push_back(c);return rec(std::move(p));}
};
int main(int argc,char**argv){int maxn=argc>1?atoi(argv[1]):11;bool only=argc<=2||atoi(argv[2])!=0;std::vector<U> prev{0};std::cout<<"n=1 classes=1\n";for(int n=2;n<=maxn;n++){int old=n-1;M all=(M(1)<<old)-1;std::unordered_set<U> next;U passed=0,tested=0;for(U c:prev){Graph g(old,c);std::array<M,11> adjc{};for(int v=0;v<old;v++)adjc[v]=all&~(g.adj[v]|(M(1)<<v));std::vector<M> redtri,bluetri;for(M t=0;t<=all;t++)if(pc(t)==3){int v=first(t);M z=t^(M(1)<<v);int w=first(z);if((g.adj[v]&z)==z&&(g.adj[w]&(z^(M(1)<<w))))redtri.push_back(t);if((adjc[v]&z)==z&&(adjc[w]&(z^(M(1)<<w))))bluetri.push_back(t);}std::vector<M> badred,badblue;if(only&&n>=7){for(M s=0;s<=all;s++)if(pc(s)==6){bool r=false,b=false;for(M t:redtri)if((s&t)==t){r=true;break;}for(M t:bluetri)if((s&t)==t){b=true;break;}if(!r)badred.push_back(s);if(!b)badblue.push_back(s);}}
 for(M x=0;x<=all;x++){tested++;M y=all^x;bool ok=true;for(M t:redtri)if((x&t)==t){ok=false;break;}if(!ok)continue;for(M t:bluetri)if((y&t)==t){ok=false;break;}if(!ok)continue;for(M s:badred){M z=s&x;bool e=false;for(M t=z;t;t&=t-1)if(g.adj[first(t)]&z){e=true;break;}if(!e){ok=false;break;}}if(!ok)continue;for(M s:badblue){M z=s&y;bool e=false;for(M t=z;t;t&=t-1)if(adjc[first(t)]&z){e=true;break;}if(!e){ok=false;break;}}if(!ok)continue;passed++;U d=c|(U(x)<<(old*(old-1)/2));next.insert(Graph(n,d).canon());}}
 prev.assign(next.begin(),next.end());std::sort(prev.begin(),prev.end());std::cout<<"n="<<n<<" classes="<<prev.size()<<" tested="<<tested<<" valid_extensions="<<passed<<std::endl;}
 if(only){std::ofstream f("/tmp/windmill/exhaust_graphs.txt");for(U c:prev)f<<c<<"\n";}return 0;}
