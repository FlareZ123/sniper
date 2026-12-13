#define WEIGHTED_FAST_LIBRARY
#include "weighted_fast.cpp"
#include <fstream>
#include <sstream>
struct OC{int n;Sig s;};
struct Group{int w=INF;Sig worst{};vector<OC> options;};
vector<Group> groups;
vector<Cap> catalogue;
int LIMIT=99;
void load(const char*path){ifstream f(path);assert(f);string line;while(getline(f,line)){if(line.substr(0,4)!="CAP ")continue;istringstream in(line.substr(4));int n;in>>n;Sig s{};for(int&i:s){char c;in>>i>>c;assert(c==',');}if(n<=LIMIT)catalogue.push_back({n,s,orient(s)});}assert(!catalogue.empty());}
void prepare(){// Every cap is assigned to one of five shifted rays. This grouping
 // is only a search optimization; group envelopes are computed from the actual
 // catalogue, and all exact sizes/orientations are enumerated on failure.
 init();vector<Type> rays=T;for(int i:{0,2}){for(int&x:rays[i].s)x++;rays[i].w+=13;rays[i].oriented=orient(rays[i].s);}
 map<pair<int,int>,Group> g;
 for(auto&c:catalogue){int best=INF,id=-1,shift=0;for(size_t i=0;i<rays.size();i++){auto&t=rays[i];int q=INF;for(auto&a:t.oriented)q=min(q,required(a,c.s));if(q<INF&&t.w+13*q<=c.n&&t.w+13*q<best){best=t.w+13*q;id=i;shift=q;}}
  // Uncovered profiles remain in their own groups, so no hypothesis about
  // the five-ray invariant is needed for this finite computation.
  if(id<0){id=100+int(g.size());shift=0;}
  auto&u=g[{id,shift}];u.w=min(u.w,c.n);for(auto&s:c.orientations){u.options.push_back({c.n,s});for(int j=0;j<14;j++)u.worst[j]=max(u.worst[j],s[j]);}
 }
 for(auto&[key,g0]:g){sort(g0.options.begin(),g0.options.end(),[](auto&a,auto&b){return tie(a.n,a.s)<tie(b.n,b.s);});groups.push_back(move(g0));}
 sort(groups.begin(),groups.end(),[](auto&a,auto&b){return tie(a.w,a.worst)<tie(b.w,b.worst);});
 T.clear();for(auto&u:groups)T.push_back({u.w,u.worst,u.worst,{u.worst}});
 candidates.resize(LIMIT+1);for(int n=0;n<=LIMIT;n++){vector<Sig> v;for(auto&c:catalogue)if(c.n<=n)for(auto&a:c.orientations){if(any_of(v.begin(),v.end(),[&](auto&b){return dom(b,a);}))continue;v.erase(remove_if(v.begin(),v.end(),[&](auto&b){return dom(a,b);}),v.end());v.push_back(a);}assert(v.size()<32);candidates[n]=move(v);}
 cerr<<"catalogue "<<catalogue.size()<<" groups "<<groups.size()<<endl;
}
template<size_t K>void finiteClose(const vector<Edge>&edges){auto cfg=configs<K>(edges);size_t cnt=0;for(auto&v:cfg)cnt+=v.size();cerr<<"K "<<K<<" configs "<<cnt<<endl;FastEval<K> e(move(cfg));size_t wc=0;for(auto&v:e.worst)wc+=v.size();auto aut=automorphisms<K>(edges);cerr<<"collapsed "<<wc<<" automorphisms "<<aut.size()<<endl;array<const Sig*,K>s{};array<int,K> ids{},sz{};uint64_t tested=0,bad=0,expanded=0,actual=0,skipped=0;set<pair<int,Sig>> missing;
 function<void(int,int)> go=[&](int k,int w){if(k==int(K)){for(auto&p:aut){bool reject=false;for(size_t i=0;i<K;i++){if(ids[p[i]]<ids[i]){reject=true;break;}if(ids[p[i]]>ids[i])break;}if(reject){skipped++;return;}}++tested;if(e.check(s,w,true))return;expanded++;array<int,K+1> rem{};for(int i=K-1;i>=0;i--)rem[i]=rem[i+1]+groups[ids[i]].w;function<void(int,int)>sub=[&](int q,int m){if(q==int(K)){actual++;if(!e.check(s,m,false)){auto v=canon(e.eval(s));if(missing.insert({m,v}).second){cout<<"MISSING "<<m<<" ";for(int i:v)cout<<i<<",";cout<<" children ";for(size_t j=0;j<K;j++){cout<<sz[j]<<":";for(int x:*s[j])cout<<x<<",";cout<<";";}cout<<endl;}bad++;}return;}for(auto&a:groups[ids[q]].options){if(m+a.n+rem[q+1]>LIMIT)break;s[q]=&a.s;sz[q]=a.n;sub(q+1,m+a.n);}s[q]=&groups[ids[q]].worst;};sub(0,0);return;}for(size_t i=0;i<groups.size();i++){int next=w+groups[i].w;if(next+int(K-k-1)*groups[0].w>LIMIT)break;ids[k]=i;s[k]=&groups[i].worst;go(k+1,next);}};go(0,0);cout<<"FINITE K "<<K<<" configs "<<cnt<<" collapsed "<<wc<<" aut "<<aut.size()<<" tested "<<tested<<" skipped "<<skipped<<" expanded "<<expanded<<" actual "<<actual<<" bad "<<bad<<" unique "<<missing.size()<<" scans "<<e.scans<<endl;}
int main(int argc,char**argv){assert(argc>=3);LIMIT=argc>3?atoi(argv[3]):99;load(argv[1]);prepare();int choice=atoi(argv[2]);if(choice==0)finiteClose<7>(cube());else if(choice==1)finiteClose<7>(wagner());else if(choice==2)finiteClose<9>(petersen());else if(choice==3){int n;while(cin>>n){vector<Edge>e(3*n/2);for(auto&[u,v]:e)cin>>u>>v;if(n==4)finiteClose<3>(e);else if(n==6)finiteClose<5>(e);else if(n==8)finiteClose<7>(e);else if(n==10)finiteClose<9>(e);else assert(false);}}else assert(false);}
