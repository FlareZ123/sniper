#include <bits/stdc++.h>
#include <omp.h>
using namespace std;using M=uint16_t;
M tbl[65536][16];
inline M mul(M a,M b){const M*t=tbl[b];return t[a&15]|(t[(a>>4)&15]<<4)|(t[(a>>8)&15]<<8)|(t[a>>12]<<12);}
int main(int argc,char**argv){
 int d=argc>1?atoi(argv[1]):12;
 for(int a=0;a<65536;a++)for(int i=1;i<16;i++){int bit=__builtin_ctz(i);tbl[a][i]=tbl[a][i^(1<<bit)]^((a>>(4*bit))&15);}
 vector<pair<M,M>> GL;
 for(int a=0;a<65536;a++){
  int b[4];for(int i=0;i<4;i++)b[i]=((a>>(4*i))&15)|(1<<(4+i));bool inv=true;
  for(int j=0;j<4;j++){int i=j;while(i<4 && !(b[i]&(1<<j)))i++;if(i==4){inv=false;break;}swap(b[i],b[j]);for(int k=0;k<4;k++)if(k!=j && (b[k]&(1<<j)))b[k]^=b[j];}
  if(inv){M z=0;for(int i=0;i<4;i++)z|=(b[i]>>4)<<(4*i);assert(mul(a,z)==0x8421 && mul(z,a)==0x8421);GL.emplace_back(a,z);}
 }
 assert(GL.size()==20160);vector<char>seen(65536);vector<pair<M,M>> pairs;int nA=0;
 for(int a=0;a<65536;a++)if(!seen[a]){
  nA++;vector<pair<M,M>> C;
  for(auto [s,t]:GL){M z=mul(mul(t,a),s);seen[z]=1;if(z==a)C.emplace_back(s,t);}
  vector<char>bs(65536);
  for(int b=0;b<65536;b++)if(!bs[b]){for(auto[s,t]:C)bs[mul(mul(t,b),s)]=1;pairs.emplace_back(a,b);}
 }
 cerr<<"A classes="<<nA<<" pair orbits="<<pairs.size()<<"\n";
 string name="/tmp/pi4_d"+to_string(d)+"_seed20261130_kernel.txt";ifstream in(name);vector<vector<int>>polys;string l;
 while(getline(in,l)){replace(l.begin(),l.end(),',',' ');istringstream ss(l);int w;vector<int>p;while(ss>>w)p.push_back(w);assert(!p.empty());polys.push_back(move(p));}
 assert(polys.size()==(d==11?8:66));
 int N=(1<<(d+1))-1;vector<char>needed(N+1);
 for(auto&p:polys)for(int w:p){assert(w>0 && w<=N);while(w){needed[w]=1;w>>=1;}}
 vector<int>idx;for(int j=2;j<=N;j++)if(needed[j])idx.push_back(j);
 cerr<<"polynomials="<<polys.size()<<" needed words="<<idx.size()<<"\n";
 auto start=chrono::steady_clock::now();
 uint64_t failed=0;
 #pragma omp parallel for schedule(static) reduction(+:failed)
 for(size_t k=0;k<pairs.size();k++){
  auto[a,b]=pairs[k];vector<M> v(N+1);v[1]=0x8421;for(int j:idx)v[j]=mul(v[j/2],j%2?b:a);
  for(auto&p:polys){M z=0;for(int w:p)z^=v[w];if(z)failed++;}
 }
 cerr<<"FAILURES="<<failed<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<"\n";
 assert(failed==0);
}
