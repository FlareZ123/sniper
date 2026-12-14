#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std; using U=uint64_t; using V=vector<U>;
int N; vector<V> P; long long nodes=0, leaves=0; int depth=0; ofstream out;
U bit(int i){return U(1)<<i;} bool legal(const V& ls,U r){for(auto l:ls)if((l&r)==r)return false;return true;}
bool add(V&ls,const V&bs,U r){bool changed=true;while(changed){changed=false;for(int i=0;i<(int)ls.size();++i)if(__builtin_popcountll(ls[i]&r)>=2){r|=ls[i];ls.erase(ls.begin()+i);changed=true;break;}}for(auto b:bs)if((r&b)==b)return false;ls.push_back(r);return true;}
bool prove(const V&ls,V bs,const vector<int>&choices,int d){++nodes;depth=max(depth,d);if(nodes%100000==0)cerr<<nodes<<" nodes depth "<<d<<"\n";vector<int> cs;int best=-1,nmin=1000;for(int i:choices){bool ok=true;int c=0;for(U r:P[i]){if(!legal(ls,r)){ok=false;break;}c+=find(bs.begin(),bs.end(),r)==bs.end();}if(!ok)continue;cs.push_back(i);if(c<nmin){nmin=c;best=i;if(!c)break;}}if(best<0){cerr<<"RESIDUAL "<<d<<"\n";for(U r:ls)cerr<<r<<",";cerr<<"\n";return false;}out<<"P "<<best<<"\n";int branches=0;for(U r:P[best]){if(find(bs.begin(),bs.end(),r)!=bs.end())continue;V nl=ls;if(add(nl,bs,r)){++branches;out<<"B "<<r<<"\n";if(!prove(nl,bs,cs,d+1))return false;}bs.push_back(r);}if(!branches)++leaves;out<<"E\n";return true;}
void combinations(int n,int k,int i,int mask,vector<int>& ret){if(k==0){ret.push_back(mask);return;}for(int j=i;j<=n-k;++j)combinations(n,k-1,j+1,mask|(1<<j),ret);}
int main(int argc,char**argv){N=atoi(argv[1]);assert(N*3<64);V X,Y,bs,ls;for(int i=0;i<N;++i){U a=bit(N+2*i)|bit(N+2*i+1);X.push_back(a|bit(i));Y.push_back(a|bit((i+N-1)%N));}bs=X;bs.insert(bs.end(),Y.begin(),Y.end());for(int i=0;i<N;++i){assert(add(ls,bs,bit((i+1)%N)|bit((i+N-2)%N)|bit(N+2*i)|bit(N+2*i+1)));}for(int i=0;i<N;++i)for(int j=0;j<N;++j)if(i!=j){int k=(j-i-1+N)%N;vector<int> heads;combinations(N-2,k,0,0,heads);for(int d=N+2*i;d<=N+2*i+1;++d)for(int head:heads){V z=X,tests;auto sw=[&](int r,int p,int s,int q){assert(r!=s && (z[r]&bit(p))&&(z[s]&bit(q)));z[r]^=bit(p)|bit(q);z[s]^=bit(p)|bit(q);for(U b:{z[r],z[s]})if(find(tests.begin(),tests.end(),b)==tests.end())tests.push_back(b);};sw(i,d,j,j);int u=i,v=j,h=(i+1)%N,t=(j+1)%N;for(int a=0;a<N-2;++a){if(head&(1<<a)){sw(i,u,h,h);u=h;h=(h+1)%N;}else{sw(i,v,t,t);v=t;t=(t+1)%N;}}sw(i,u,j,d);assert(z==Y);bool ok=true;for(U b:tests)if(!legal(ls,b)){ok=false;break;}if(ok)P.push_back(tests);}}cerr<<"N "<<N<<" templates "<<P.size()<<"\n";vector<int>cs(P.size());iota(cs.begin(),cs.end(),0);out.open("shortstar"+to_string(N)+".cert");bool ok=prove(ls,bs,cs,0);cerr<<"RESULT "<<ok<<" nodes "<<nodes<<" leaves "<<leaves<<" depth "<<depth<<"\n";return !ok;}
