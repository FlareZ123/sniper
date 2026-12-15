// Exact integral quotient reassignment using the entire shortest residual
// path DAG, rather than a single frozen reverse forest. Heuristic choice;
// every retained bound is certified by independent integer checks.
#define main old_tuple_main
#include "tuple_transport_agent138.cpp"
#undef main
#include "layered_core_agent138.hpp"
#include <immintrin.h>
struct Item {array<int,3> key; M e,comp;int b=-1,c=-1;};
struct Group {array<int,3> key; int lo,hi,arc;};
int main(int argc,char**argv){
 r=argc>1?atoi(argv[1]):9;int rounds=argc>2?atoi(argv[2]):100,seed=argc>3?atoi(argv[3]):138,tries=argc>4?atoi(argv[4]):256,refresh=argc>5?atoi(argv[5]):4096;assert(r>=2&&r<=9&&refresh>0);
 n=3*r+1;full=(1u<<n)-1;
 for(int i=0;i<=n;i++){C[i][0]=1;for(int j=1;j<=min(i,r);j++)C[i][j]=(i?C[i-1][j-1]+C[i-1][j]:0);}
 int V=C[n][r];vector<int>id(V,-1),single(1u<<(n-2),-1);vector<M>s,I,P;
 for(M m=(1u<<r)-1;m<=full;m=nxt(m)){if(__builtin_popcount(m&3)==1){id[idx(m)]=s.size();if(m&1)single[m>>2]=s.size();else assert(single[m>>2]+1==(int)s.size());s.push_back(m);}else if(!(m&3)&&allowed(m)){if(fibre(m))I.push_back(m);else P.push_back(m);}}
 int ns=s.size(),ni=I.size();for(int i=0;i<ni;i++)id[idx(I[i])]=ns+i;
 vector<Item>items;items.reserve(P.size());
 for(M e:P){M f=early(e,false),g=early(e,true),l=pred(e);assert(f&&__builtin_popcount(f&3)==1&&valid(e,f));if(g&&(g&3)==3){int p=2;while(g>>p&1)p++;g=(g&~2u)|(1u<<p);}if(g&&__builtin_popcount(g&3)!=1)g=0;if(g)assert(valid(e,g));if(l)assert(fibre(l)&&allowed(l));array<int,3>k={id[idx(f)],g?id[idx(g)]:-1,l?id[idx(l)]:-1};assert(k[0]>=0&&(!g||k[1]>=0)&&(!l||k[2]>=ns));if(k[0]==k[1])k[1]=-1;if(k[1]>=0&&k[1]<k[0])swap(k[0],k[1]);M comp=full&~(e|3u);comp^=1u<<(31-__builtin_clz(comp));items.push_back({k,e,comp});}
 sort(items.begin(),items.end(),[](auto&a,auto&b){return tie(a.key,a.e)<tie(b.key,b.e);});
 vector<Group>G;for(int i=0,j;i<(int)items.size();i=j){for(j=i+1;j<(int)items.size()&&items[j].key==items[i].key;j++);G.push_back({items[i].key,i,j,-1});}
 int gs=ns+ni,S=gs+G.size(),T=S+1,inf=2*P.size()+1;LayerFlow f(T+1,S,T);f.a.reserve(62000000);vector<int>load(ns),sink(gs);
 for(int i=0;i<ns;i++){load[i]=f.add(S,i,0);sink[i]=f.add(i,T,1);M m=s[i];for(int p=0;p<n-1;p++)if((m>>p&3)==1){int j=id[idx(m^(3u<<p))];if(j>=0&&j<ns)f.add(i,j,inf);}}
 L imcap=0;for(int i=0;i<ni;i++){int c=fibre(I[i])-1;imcap+=c;sink[ns+i]=f.add(ns+i,T,c);M m=I[i];for(int p=0;p<n-1;p++)if((m>>p&3)==2){int j=id[idx(m^(3u<<p))];if(j>=ns)f.add(ns+i,j,inf);}}
 for(int i=0;i<(int)G.size();i++){auto &g=G[i];g.arc=f.add(S,gs+i,g.hi-g.lo);for(int j:g.key)if(j>=0)f.add(gs+i,j,inf);}
 cerr<<"rank "<<r<<" stars "<<ns<<" images "<<ni<<" cap "<<imcap<<" P "<<P.size()<<" groups "<<G.size()<<" edges "<<f.a.size()/2<<"\n";
 int demand=P.size(),matches=0;
 if(argc>6){ifstream in(argv[6]);assert(in);M e,b,c;unordered_map<M,pair<M,M>>saved;while(in>>e>>b>>c){assert(saved.emplace(e,make_pair(b,c)).second);}for(auto&g:G){for(int j=g.lo;j<g.hi;j++){auto&it=items[j];auto p=saved.find(it.e);if(p==saved.end())continue;M b=p->second.first,c=p->second.second;assert((b&3)==1&&(c&3)==2&&__builtin_popcount(b)==r&&__builtin_popcount(c)==r&&!(b&c)&&!(it.e&(b|c)));it.b=id[idx(b)];it.c=id[idx(c)];assert(it.b>=0&&it.b<ns&&it.c>=0&&it.c<ns);assert(f.a[g.arc].c>0);f.a[g.arc].c--;f.a[load[it.b]].c++;f.a[load[it.c]].c++;matches++;}}assert(matches==(int)saved.size());demand+=matches;}
 int value=f.run(ns,ni,gs);cerr<<"INITIAL "<<value<<"/"<<demand<<" gap "<<demand-value<<"\n";
 vector<M>splits;M cm=(1u<<(2*r-2))-1;for(M x=(1u<<(r-1))-1;x<=cm;x=nxt(x))splits.push_back(x);mt19937 rng(seed);shuffle(splits.begin(),splits.end(),rng);
 vector<int>order(G.size()),itemGroup(items.size());iota(order.begin(),order.end(),0);for(int i=0;i<(int)G.size();i++)for(int j=G[i].lo;j<G[i].hi;j++)itemGroup[j]=i;
 vector<int>cutWeight(gs);vector<pair<int,int>>best(items.size(),{-1,-1});int bestgap=demand-value,bestM=matches;for(int j=0;j<(int)items.size();j++)best[j]={items[j].b,items[j].c};
 auto remove=[&](int arc,int v){if(f.a[arc].c){f.change(arc,-1);return;}assert(f.a[arc^1].c>0);f.change(arc^1,-1);value--;while(v!=T){int k=f.head[v];for(;k>=0;k=f.a[k].next)if(!(k&1)&&f.a[k^1].c)break;assert(k>=0);f.change(k,1);f.change(k^1,-1);v=f.a[k].v;}};
 auto add=[&](int arc,int v){if(f.augmentLayer(v)){f.change(arc^1,1);value++;}else f.change(arc,1);};
 auto replace=[&](int j,int b,int c,bool strict){auto&it=items[j];auto&g=G[itemGroup[j]];int oldv=value,oldD=demand,oldM=matches,oldgap=demand-value;f.journal.clear();if(it.b<0)remove(g.arc,gs+itemGroup[j]);else{remove(load[it.b],it.b);remove(load[it.c],it.c);demand--;matches--;}
 if(b<0)add(g.arc,gs+itemGroup[j]);else{add(load[b],b);add(load[c],c);demand++;matches++;}if(strict&&demand-value>oldgap){f.rollback();value=oldv;demand=oldD;matches=oldM;return false;}it.b=b;it.c=c;return true;};
 auto checkpoint=[&](bool save){vector<int>lc(ns);int mc=0;for(auto&g:G){int one=0;for(int j=g.lo;j<g.hi;j++){auto&it=items[j];if(it.b<0){assert(it.c<0);one++;}else{assert(it.b<ns&&it.c>=0&&it.c<ns&&(s[it.b]&3)==1&&(s[it.c]&3)==2&&!(s[it.b]&s[it.c])&&!(it.e&(s[it.b]|s[it.c])));lc[it.b]++;lc[it.c]++;mc++;}}assert(f.a[g.arc].c+f.a[g.arc^1].c==one);}assert(mc==matches&&demand==(int)P.size()+matches);for(int i=0;i<ns;i++)assert(f.a[load[i]].c+f.a[load[i]^1].c==lc[i]);for(int i=0;i<gs;i++)assert(f.a[sink[i]].c+f.a[sink[i]^1].c==(i<ns?1:fibre(I[i-ns])-1));assert(!f.bfs());vector<L>bal(T+1);L cut=0;for(int k=0;k<(int)f.a.size();k+=2){auto a=f.a[k],b=f.a[k^1];assert(a.c>=0&&b.c>=0);bal[b.v]-=b.c;bal[a.v]+=b.c;if(f.level[b.v]>=0&&f.level[a.v]<0)cut+=a.c+b.c;}for(int i=0;i<=T;i++)assert(bal[i]==(i==S?-value:i==T?value:0));assert(cut==value);cout<<"CHECKPOINT VERIFIED rank "<<r<<" flow "<<value<<" demand "<<demand<<" cut "<<cut<<" M "<<matches<<" gap "<<demand-value<<" bound "<<ns+C[n-2][r-2]+demand-value<<endl;if(save){ofstream out("layerbest"+to_string(r)+"_"+to_string(seed)+".txt");for(auto&it:items)if(it.b>=0)out<<it.e<<' '<<s[it.b]<<' '<<s[it.c]<<'\n';ofstream co("layercut"+to_string(r)+"_"+to_string(seed)+".txt");for(int i=0;i<ns;i++)if(f.level[i]>=0)co<<"S "<<s[i]<<'\n';for(int i=0;i<ni;i++)if(f.level[ns+i]>=0)co<<"I "<<I[i]<<'\n';}};
 checkpoint(false);int stagnant=0;
 // A candidate can use any level-decreasing residual path. Failed tentative
 // moves may discard path cursors but never invalidate the flow certificate.
 for(int round=0;round<rounds&&value<demand;round++){
   assert(!f.bfs());for(int i=0;i<gs;i++)cutWeight[i]+=f.level[i]>=0;f.labels();shuffle(order.begin(),order.end(),rng);int oldgap=demand-value,changes=0,converted=0,mutated=0,reverted=0,attempt=0;
   int budget=max(2000,min(250000,3*oldgap));
   auto route=[&](int v){return f.dist[v]>=0&&f.curPath[v]>=0;};
   auto choose=[&](int j,int oldcharge,int trial,bool require_route){M comp=items[j].comp;int st=rng()%splits.size(),bb=-1,cc=-1,bscore=INT_MAX;
      for(int q=0;q<min(trial,(int)splits.size());q++){M u=_pdep_u32(splits[(st+q)%splits.size()],comp),v=comp^u;int x=single[u>>2],y=single[v>>2]+1;int charge=(f.level[x]>=0)+(f.level[y]>=0);if(charge>=oldcharge)continue;int rx=route(x),ry=route(y);if(require_route&&rx+ry==0)continue;int score=100000*charge+10000*(2-rx-ry)+cutWeight[x]+cutWeight[y]+(rx?min(1000,f.dist[x]):0)+(ry?min(1000,f.dist[y]):0);if(score<bscore){bb=x;cc=y;bscore=score;if(score<=2)break;}}
      return pair<int,int>{bb,cc};};
   int nextrefresh=refresh,failures=0;
   for(int pass=0;pass<4&&changes<budget;pass++)for(int gi:order){if(changes>=budget)break;auto&g=G[gi];int pcharge=1;for(int k:g.key)if(k>=0&&f.level[k]<0)pcharge=0;int len=g.hi-g.lo,offset=rng()%len;
      for(int t=0;t<len&&changes<budget;t++){int j=g.lo+(offset+t)%len;auto&it=items[j];bool wasP=it.b<0;int oldcharge=wasP?pcharge:(f.level[it.b]>=0)+(f.level[it.c]>=0);if(!oldcharge)continue;
       if(pass==0&&(!wasP||!f.a[g.arc].c))continue;if(pass==1&&(wasP||(!f.a[load[it.b]].c&&!f.a[load[it.c]].c)))continue;if(pass==2&&(!wasP||f.a[g.arc].c))continue;if(pass==3&&wasP)continue;
       if(!wasP&&pcharge<oldcharge&&replace(j,-1,-1,true)){reverted++;changes++;}else{if(wasP&&demand>=ns+imcap)continue;attempt++;auto [b,c]=choose(j,oldcharge,tries,true);if(b<0){failures++;continue;}if(replace(j,b,c,true)){if(wasP)converted++;else mutated++;changes++;}else failures++;}
       if(changes>=nextrefresh){f.labels();nextrefresh=changes+refresh;}
      }
   }
   assert(demand-value<=oldgap);int extra=f.run(ns,ni,gs);value+=extra;cerr<<"LAYERROUND "<<round<<" change "<<changes<<" PtoM "<<converted<<" MtoM "<<mutated<<" MtoP "<<reverted<<" attempts "<<attempt<<" failures "<<failures<<" extra "<<extra<<" M "<<matches<<" gap "<<demand-value<<"\n";
   if(demand-value<bestgap){bestgap=demand-value;bestM=matches;for(int j=0;j<(int)items.size();j++)best[j]={items[j].b,items[j].c};checkpoint(true);stagnant=0;}else stagnant++;
   if(!changes||stagnant>=2){if(tries<(int)splits.size())tries=min((int)splits.size(),tries*2);else if(stagnant>=3)break;}
 }
 assert(demand-value==bestgap);checkpoint(true);
 cout<<"VERIFIED LAYERED rank "<<r<<" flow "<<value<<"/"<<demand<<" matching "<<matches<<" gap "<<demand-value<<" bound "<<ns+C[n-2][r-2]+demand-value<<"\n";
 return 0;
}
