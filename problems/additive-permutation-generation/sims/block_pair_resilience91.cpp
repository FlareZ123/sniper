#include <algorithm>
#include <array>
#include <atomic>
#include <bit>
#include <chrono>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <numeric>
#include <thread>
#include <vector>
using namespace std; using U=uint32_t; using V=uint64_t;
struct S {U mask; U reverse;vector<U> blocks;};
struct Graph {array<U,32> a{};};
int t=4,r=10,n=21,s=8;U full=(1u<<21)-1;
U rev(U m){U w=0;while(m){int i=countr_zero(m);m&=m-1;w|=1u<<(n-1-i);}return w;}
vector<S> supports(){vector<S>out;U h=(1u<<t)-1;while(h<=full){U m=full^h;vector<U>b;int prev=-100;for(int i=0;i<n;i++)if(m>>i&1){if(i-prev>2||i-r>s)b.push_back(0);b.back()|=1u<<i;prev=i;}out.push_back({m,rev(m),b});U low=h&-h, next=h+low;h=next|(((h^next)>>2)/low);}return out;}
U sums(U b,U c){V z=0;while(b){int i=countr_zero(b);b&=b-1;z|=(V)c<<i;}return (U)(z>>r)&full;}
Graph graph(const vector<U>&B,const vector<U>&C){Graph g;for(U b:B)for(U c:C){U z=sums(b,c);if(z==full){g.a.fill(full);return g;}U w=z;while(w){int k=countr_zero(w);w&=w-1;g.a[k]|=z;}}return g;}
bool connected(const Graph&g,U m){if(!m)return true;U todo=m&-m,seen=0;while(todo){int u=countr_zero(todo);todo&=todo-1;seen|=1u<<u;todo|=g.a[u]&m&~seen;}return seen==m;}
bool finish(const S&A,const S&B,const S&C){array<vector<U>,3>v={A.blocks,B.blocks,C.blocks};for(;;){size_t old=v[0].size()+v[1].size()+v[2].size();for(int i=0;i<3;i++){vector<U> &a=v[i];const vector<U>&b=v[(i+1)%3];const vector<U>&c=v[(i+2)%3];for(U x:b)for(U y:c){U z=rev(sums(x,y));U u=0;size_t hits=0;for(size_t j=0;j<a.size();){if(z&a[j]){u|=a[j];hits++;a[j]=a.back();a.pop_back();}else j++;}if(hits)a.push_back(u);}}size_t now=v[0].size()+v[1].size()+v[2].size();if(v[0].size()==1||v[1].size()==1||v[2].size()==1)return true;if(now==old)return false;}}
struct Stats{uint64_t pairs=0,weak=0,witness_pairs=0,candidates=0,disconnected=0,allthree=0;};
vector<S>A; vector<int>lookup; atomic<int>nexti{0}; atomic<bool>fail{false};
struct Worker{vector<int>seen;int stamp=0;Stats st;int i,j;Graph g;
 Worker():seen(A.size(),0){}
 void candidate(U h){int k=lookup[rev(h)];if(k<0||k<j||seen[k]==stamp)return;seen[k]=stamp;st.candidates++;if(connected(g,A[k].reverse))return;st.disconnected++;if(connected(graph(A[i].blocks,A[k].blocks),A[j].reverse))return;if(connected(graph(A[j].blocks,A[k].blocks),A[i].reverse))return;st.allthree++;if(finish(A[i],A[j],A[k]))return;cerr<<"FAIL masks "<<A[i].mask<<" "<<A[j].mask<<" "<<A[k].mask<<"\n";fail=true;}
 // Find internal vertices of a retained u-v path. 0 means no path (u,v are nonadjacent).
 U path(int u,int v,U holes){U seen=1u<<u,front=seen;int parent[32];parent[u]=-1;while(front){int x=countr_zero(front);front&=front-1;U add=g.a[x]&full&~holes&~seen;while(add){int y=countr_zero(add);add&=add-1;parent[y]=x;if(y==v){U p=0;for(int z=parent[v];z!=u;z=parent[z])p|=1u<<z;return p;}seen|=1u<<y;front|=1u<<y;}}return 0;}
 void separate(int u,int v,U h,U avail,int need){U p=path(u,v,h);if(!p){extend(h,avail,need);return;}if(!need)return;while(p){U bit=p&-p;p^=bit;if(!(avail&bit))continue;avail^=bit;separate(u,v,h|bit,avail,need-1);}}
 void extend(U h,U avail,int need){if(!need){candidate(h);return;}while(popcount(avail)>=need){U bit=avail&-avail;avail^=bit;extend(h|bit,avail,need-1);}}
 void run(){while(!fail&&(i=nexti++)<(int)A.size()){for(j=i;j<(int)A.size();j++){st.pairs++;g=graph(A[i].blocks,A[j].blocks);bool weak=false;++stamp;if(stamp==INT32_MAX){fill(seen.begin(),seen.end(),0);stamp=1;}
 // Every disconnected triple has a sorted pair i,j of the two smallest supports.
 // For an actual disconnected induced graph, vertices u,v in distinct components are nonadjacent and all common neighbors are holes.
 for(int u=0;u<n;u++){U non=(full&~g.a[u])&~((1u<<(u+1))-1);while(non){int v=countr_zero(non);non&=non-1;U common=g.a[u]&g.a[v];int count=popcount(common);if(count>t)continue;weak=true;st.witness_pairs++;U avail=full&~(common|(1u<<u)|(1u<<v));separate(u,v,common,avail,t-count);}}if(weak)st.weak++;
 if(fail)return;}if(i%5000==0)cerr<<"i="<<i<<" done\n";}}
};
int main(int argc,char**argv){if(argc>1){t=atoi(argv[1]);r=2*t+2;n=2*r+1;s=t+4;if(n>25||t<1)return 2;full=(1u<<n)-1;}int threads=argc>2?atoi(argv[2]):4;if(threads<1)return 2;A=supports();lookup.assign((size_t)full+1,-1);for(int i=0;i<(int)A.size();i++)lookup[full^A[i].mask]=i;cerr<<"supports "<<A.size()<<"\n";vector<Worker>w(threads);vector<thread>th;auto start=chrono::steady_clock::now();for(auto&x:w)th.emplace_back([&x]{x.run();});for(auto&x:th)x.join();Stats z;for(auto&x:w){z.pairs+=x.st.pairs;z.weak+=x.st.weak;z.witness_pairs+=x.st.witness_pairs;z.candidates+=x.st.candidates;z.disconnected+=x.st.disconnected;z.allthree+=x.st.allthree;}cout<<(fail?"FAIL":"PASS")<<" t="<<t<<" supports="<<A.size()<<" pairs="<<z.pairs<<" weak="<<z.weak<<" witness_pairs="<<z.witness_pairs<<" candidate_masks="<<z.candidates<<" disconnected="<<z.disconnected<<" allthree="<<z.allthree<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";return fail?1:0;}
