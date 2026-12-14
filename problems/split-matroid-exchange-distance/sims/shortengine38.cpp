#include <algorithm>
#include <cassert>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <numeric>
#include <vector>
using namespace std; using U=uint64_t; using V=vector<U>;
vector<V> P; long long nodes=0, leaves=0; int depth=0; ofstream out;
bool legal(const V& ls,U r){for(auto l:ls)if((l&r)==r)return false;return true;}
bool add(V&ls,const V&bs,U r){for(int i=0;i<(int)ls.size();){if(__builtin_popcountll(ls[i]&r)>=2){r|=ls[i];ls[i]=ls.back();ls.pop_back();i=0;}else ++i;}for(auto b:bs)if((r&b)==b)return false;ls.push_back(r);return true;}
bool prove(const V&ls,V bs,const vector<int>&choices,int d){++nodes;depth=max(depth,d);if(nodes%100000==0)cerr<<nodes<<" nodes depth "<<d<<"\n";vector<int> cs;int best=-1,nmin=1000;for(int i:choices){bool ok=true;int c=0;for(U r:P[i]){if(!legal(ls,r)){ok=false;break;}c+=find(bs.begin(),bs.end(),r)==bs.end();}if(!ok)continue;cs.push_back(i);if(c<nmin){nmin=c;best=i;if(!c)break;}}if(best<0){cerr<<"RESIDUAL "<<d<<"\n";return false;}out<<"P "<<best<<"\n";int branches=0;for(U r:P[best]){if(find(bs.begin(),bs.end(),r)!=bs.end())continue;V nl=ls;if(add(nl,bs,r)){++branches;out<<"B "<<r<<"\n";if(!prove(nl,bs,cs,d+1))return false;}bs.push_back(r);}if(!branches)++leaves;out<<"E\n";return true;}
V read(istream&f){int n;f>>n;V x(n);for(auto& r:x)f>>r;return x;}
int main(int argc,char**argv){ifstream in(argv[1]);out.open(argv[2]);int roots;in>>roots;for(int k=0;k<roots;++k){V pat=read(in),ls=read(in),bs=read(in);int n;in>>n;P.clear();while(n--)P.push_back(read(in));out<<"R";for(auto x:pat)out<<" "<<x;out<<"\n";cerr<<"Root "<<k<<" templates "<<P.size()<<"\n";vector<int>cs(P.size());iota(cs.begin(),cs.end(),0);if(!prove(ls,bs,cs,0))return 1;cerr<<"PASS cumulative nodes "<<nodes<<" leaves "<<leaves<<" depth "<<depth<<"\n";}return 0;}
