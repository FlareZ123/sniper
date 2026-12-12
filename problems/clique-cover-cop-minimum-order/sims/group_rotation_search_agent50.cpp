// Exact finite-group translation-clique search. C++20, no external dependencies.
#include <algorithm>
#include <array>
#include <bit>
#include <chrono>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <map>
#include <random>
#include <stdexcept>
#include <string>
#include <vector>
using namespace std;
using Mask=uint16_t; using Word=uint64_t;
struct Group {
 int m=1, M, full; string name; bool abelian=true; vector<int> factors,neg; vector<vector<int>> add;
 vector<vector<Mask>> tr,rt; vector<Mask> inv,canonical,rcanonical; vector<int> shift;
 Group(string spec):name(move(spec)) {
  if(name=="A4"){
   vector<array<int,4>> p;array<int,4> v={0,1,2,3};do{int k=0;for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)k+=v[i]>v[j];if(k%2==0)p.push_back(v);}while(next_permutation(v.begin(),v.end()));
   m=p.size();abelian=false;add.assign(m,vector<int>(m));
   for(int a=0;a<m;a++)for(int b=0;b<m;b++){array<int,4> z;for(int i=0;i<4;i++)z[i]=p[a][p[b][i]];add[a][b]=find(p.begin(),p.end(),z)-p.begin();}
  }else if(name[0]=='D'){
   bool dic=name.rfind("Dic",0)==0;int n=stoi(name.substr(dic?3:1)),q=dic?2*n:n;
   m=2*q;abelian=false;add.assign(m,vector<int>(m));
   for(int a=0;a<m;a++)for(int b=0;b<m;b++){int A=a%q,B=a/q,C=b%q,E=b/q;int r=(A+(B?-C:C)+(dic?n*B*E:0)+q)%q;add[a][b]=r+q*((B+E)%2);}
  }else{
   string s=name;while(true){auto p=s.find(',');factors.push_back(stoi(s.substr(0,p)));if(p==string::npos)break;s=s.substr(p+1);}
   for(int x:factors){if(x<2)throw runtime_error("factor");m*=x;}
   if(m>13||m<2)throw runtime_error("order outside 2..13");add.assign(m,vector<int>(m));
   for(int a=0;a<m;a++)for(int b=0;b<m;b++){int x=a,y=b,z=0,w=1;for(int d:factors){z+=w*((x%d+y%d)%d);x/=d;y/=d;w*=d;}add[a][b]=z;}
  }
  if(m>13||m<2)throw runtime_error("order outside 2..13");M=1<<m;full=M-1;neg.assign(m,-1);
  for(int a=0;a<m;a++){
   if(add[0][a]!=a||add[a][0]!=a)throw runtime_error("identity");
   for(int b=0;b<m;b++){if(add[a][b]==0&&add[b][a]==0)neg[a]=b;for(int c=0;c<m;c++)if(add[add[a][b]][c]!=add[a][add[b][c]])throw runtime_error("associativity");}
   if(neg[a]<0)throw runtime_error("inverse");
  }
  tr.assign(m,vector<Mask>(M));rt=tr;inv.resize(M);canonical.resize(M);rcanonical.resize(M);shift.resize(M);
  for(int s=1;s<M;s++){int b=countr_zero((unsigned)s),r=s&(s-1);inv[s]=inv[r]|(1<<neg[b]);for(int t=0;t<m;t++){tr[t][s]=tr[t][r]|(1<<add[t][b]);rt[t][s]=rt[t][r]|(1<<add[b][t]);}}
  for(int s=0;s<M;s++){int d=s;for(int t=1;t<m;t++)d=min(d,int(tr[t][s]));canonical[s]=d;int e=s;for(int t=1;t<m;t++)e=min(e,int(rt[t][s]));rcanonical[s]=e;for(int t=0;t<m;t++)if(tr[t][d]==s){shift[s]=t;break;}}
 }
 Word translate(Word w,int t)const {return Word(tr[t][w&full])|(Word(tr[t][(w>>m)&full])<<m)|(Word(tr[t][(w>>(2*m))&full])<<(2*m));}
};
struct Search {
 Group g; int m,M,full,N; Word all; vector<int> sets,id; vector<vector<Mask>> f; vector<int8_t> diffcache;
 uint64_t triples=0,stage1=0,stage2=0,stage3=0,phases=0,games=0; map<array<int,3>,array<uint64_t,3>> stats;
 vector<Word> nb,K,R; vector<int> order;
 Search(string fs):g(move(fs)),m(g.m),M(g.M),full(g.full),N(3*m),all((Word(1)<<N)-1),id(M,-1),diffcache(size_t(M)*M,-1),nb(N),K(9*m),R(9*m),order(9*m){
  // Deliberately include empty and full cross relations; only disconnected
  // class-level graphs are omitted. No inherited degree/core assumption.
  for(int s=0;s<M;s++)if(g.canonical[s]==s){id[s]=sets.size();sets.push_back(s);}
  int z=sets.size();vector<vector<uint8_t>> cov(z,vector<uint8_t>(M));
  for(int i=0;i<z;i++)for(int t=0;t<m;t++){int s=g.tr[t][sets[i]],r=s;while(true){cov[i][r]=1;if(!r)break;r=(r-1)&s;}}
  f.assign(z,vector<Mask>(z));
  for(int i=0;i<z;i++)for(int j=0;j<z;j++){int D=sets[i],bad=0;for(int w=0;w<m;w++){int s=g.tr[w][D];if(cov[j][D&~s])bad|=s;}f[i][j]=full^bad;}
 }
 Mask F(int d,int e)const{return g.tr[g.shift[d]][f[id[g.canonical[d]]][id[g.canonical[e]]]];}
 bool pair(int a,int b){
  if(popcount((unsigned)a)*popcount((unsigned)b)<m)return false;
  auto&c=diffcache[size_t(a)*M+b];if(c>=0)return c;
  int z=0;for(int x=a;x;x&=x-1){z|=g.tr[g.neg[countr_zero((unsigned)x)]][b];if(z==full){c=1;return true;}}
  c=0;return false;
 }
 void adj(int A,int B,int C){
  int ds[3][3]={{full,A,B},{g.inv[A],full,C},{g.inv[B],g.inv[C],full}};
  for(int i=0;i<3;i++)for(int x=0;x<m;x++){Word w=0;for(int j=0;j<3;j++)w|=Word(g.tr[x][ds[i][j]])<<(j*m);nb[i*m+x]=w;}
 }
 Word reach(Word x)const{Word w=0;while(x){int i=countr_zero(x);x&=x-1;w|=nb[i];}return w;}
 int ix(int i,int j,int t)const{return (3*i+j)*m+t;}
 // Ordered, translation-normalized cops: (i,0),(j,t). Every robber
 // state is represented. The initial F-prune is proved in the manuscript.
 bool kernel(int A,int B,int C,bool rotation=true){
  adj(A,B,C);int ds[3][3]={{full,A,B},{g.inv[A],full,C},{g.inv[B],g.inv[C],full}};
  for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int t=0;t<m;t++){
   int p=ix(i,j,t);K[p]=all&~(nb[i*m]|nb[j*m+t]);
   if(rotation&&i!=j){int h=3-i-j;Mask a=F(ds[h][i],ds[j][i]),b=F(ds[h][j],ds[i][j]);K[p]&=Word(g.inv[a]&g.tr[t][g.inv[b]])<<(h*m);}
   if(!K[p])return false;
   R[p]=reach(K[p]);order[p]=p;
  }
  sort(order.begin(),order.end(),[&](int a,int b){return popcount(K[a])<popcount(K[b]);});
  bool changed=true;
  while(changed){changed=false;
   for(int p:order){int i=p/(3*m),j=(p/m)%3,t=p%m;Word old=K[p],cur=old;
    for(Word xx=nb[i*m];xx;xx&=xx-1){int x=countr_zero(xx),u=x%m,ip=x/m;
     for(Word yy=nb[j*m+t];yy;yy&=yy-1){int y=countr_zero(yy),jp=y/m,v=y%m,q=ix(ip,jp,g.add[g.neg[u]][v]);
      cur &= g.translate(R[q],u);if(!cur)return false;
     }
    }
    if(cur!=old){K[p]=cur;R[p]=reach(cur);changed=true;}
   }
  }
  return true;
 }
 // Independent unquotiented, synchronous full state update.
 bool full_kernel(int A,int B,int C){
  adj(A,B,C);vector<Word> k(N*N),r(N*N),next(N*N);for(int a=0;a<N;a++)for(int b=0;b<N;b++){int p=a*N+b;k[p]=all&~(nb[a]|nb[b]);if(!k[p])return false;}
  while(true){for(int p=0;p<N*N;p++)r[p]=reach(k[p]);bool change=false;
   for(int a=0;a<N;a++)for(int b=0;b<N;b++){int p=a*N+b;Word w=k[p];for(Word xx=nb[a];xx;xx&=xx-1){int x=countr_zero(xx);for(Word yy=nb[b];yy;yy&=yy-1){int y=countr_zero(yy);w&=r[x*N+y];if(!w)return false;}}next[p]=w;change|=w!=k[p];}
   if(!change)return true;k.swap(next);
  }
 }
 void save(int A,int B,int C,const string&path){
  if(!kernel(A,B,C,false)||!full_kernel(A,B,C))throw runtime_error("positive independent mismatch");
  if(!kernel(A,B,C,true))throw runtime_error("rotation mismatch");
  ofstream out(path);if(!out)throw runtime_error("output");out<<"{\"order\":"<<N<<",\"group_factors\":[";for(int i=0;i<(int)g.factors.size();i++){if(i)out<<',';out<<g.factors[i];}out<<"],\"relations\":["<<A<<','<<B<<','<<C<<"],\"adjacency_closed\":[";
  for(int v=0;v<N;v++){if(v)out<<',';out<<nb[v];}out<<"],\"clique_parts\":[";for(int v=0;v<N;v++){if(v)out<<',';out<<v/m;}out<<"],\"labels\":[";for(int v=0;v<N;v++){if(v)out<<',';out<<v;}out<<"],\"losing_robber_masks\":[";bool first=true;
  for(int a=0;a<N;a++)for(int b=a;b<N;b++){if(!first)out<<',';first=false;int u=a%m,t=g.add[g.neg[u]][b%m];out<<g.translate(K[ix(a/m,b/m,t)],u);}out<<"]}\n";
 }
 void selftest(){
  mt19937_64 rng(501208+m);for(int s=0;s<300;s++){int a=rng()%M,b=rng()%M,c=rng()%M;if(s%2==0){auto sparse=[&](){int d=0;for(int k=0;k<2+(s%3);k++)d|=1<<(rng()%m);return d;};a=sparse();b=sparse();c=sparse();}bool x=kernel(a,b,c,true),y=kernel(a,b,c,false),z=full_kernel(a,b,c);if(x!=y||x!=z)throw runtime_error("oracle mismatch");}
  if(g.name=="13"){int D=1+2+16+64;if(!kernel(D,g.inv[D],D,true)||!full_kernel(D,g.inv[D],D))throw runtime_error("known39 failed");}
  cout<<"selftest PASS group="<<g.name<<" m="<<m<<"\n";
 }
 bool enumerate_abelian(int lo,int hi,const string&path,int astart=0){
  auto start=chrono::steady_clock::now();vector<int> ds;for(int d:sets)if(lo<=popcount((unsigned)d)&&popcount((unsigned)d)<=hi)ds.push_back(d);
  for(int ia=astart;ia<(int)ds.size();ia++){int a=ds[ia];for(int ib=ia;ib<(int)ds.size();ib++){int b=ds[ib];for(int c:ds){
   if((a!=0)+(b!=0)+(c!=0)<2)continue;
   array<int,3> deg={popcount((unsigned)a),popcount((unsigned)b),popcount((unsigned)c)};sort(deg.begin(),deg.end());auto &s=stats[deg];s[0]++;triples++;
   if(!pair(F(a,g.inv[c]),F(b,c)))continue;stage1++;
   if(!pair(F(g.inv[a],g.inv[b]),F(c,b)))continue;stage2++;
   if(!pair(F(g.inv[b],g.inv[a]),F(g.inv[c],a)))continue;stage3++;s[1]++;
   vector<int> cs;for(int t=0;t<m;t++)cs.push_back(g.tr[t][c]);sort(cs.begin(),cs.end());cs.erase(unique(cs.begin(),cs.end()),cs.end());
   for(int d:cs){phases++;s[2]++;games++;if(kernel(a,b,d)){save(a,b,d,path);cout<<"FOUND "<<a<<' '<<b<<' '<<d<<" games "<<games<<endl;return true;}}
  }}
   if(ia%20==0)cout<<"progress m="<<m<<" ia="<<ia<<"/"<<ds.size()<<" triples="<<triples<<" survivors="<<stage3<<" games="<<games<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
  }
  cout<<"COMPLETE m="<<m<<" factors=";for(int x:g.factors)cout<<x<<',';cout<<" reps="<<ds.size()<<" triples="<<triples<<" stage1="<<stage1<<" stage2="<<stage2<<" stage3="<<stage3<<" phases="<<phases<<" games="<<games<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
  for(auto [d,s]:stats)if(s[1])cout<<"degree "<<d[0]<<','<<d[1]<<','<<d[2]<<" triples="<<s[0]<<" survivors="<<s[1]<<" phases="<<s[2]<<'\n';
  return false;
 }
 bool enumerate_nonabelian(int lo,int hi,const string&path,int astart=0){
  auto start=chrono::steady_clock::now();vector<int> ds,cs;
  for(int d=0;d<M;d++)if(lo<=popcount((unsigned)d)&&popcount((unsigned)d)<=hi){cs.push_back(d);if(g.rcanonical[d]==d)ds.push_back(d);}
  for(int ia=astart;ia<(int)ds.size();ia++){int a=ds[ia];for(int ib=ia;ib<(int)ds.size();ib++){int b=ds[ib];Mask fa=F(g.inv[a],g.inv[b]),fb=F(g.inv[b],g.inv[a]);
   for(int c:cs){if((a!=0)+(b!=0)+(c!=0)<2)continue;triples++;
    if(!pair(fa,F(c,b)))continue;stage1++;
    if(!pair(fb,F(g.inv[c],a)))continue;stage2++;
    if(!pair(F(a,g.inv[c]),F(b,c)))continue;stage3++;games++;
    if(kernel(a,b,c)){save(a,b,c,path);cout<<"FOUND "<<a<<' '<<b<<' '<<c<<" games "<<games<<endl;return true;}
   }
  }if(ia%20==0)cout<<"progress group="<<g.name<<" ia="<<ia<<"/"<<ds.size()<<" triples="<<triples<<" games="<<games<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}
  cout<<"COMPLETE group="<<g.name<<" m="<<m<<" right_reps="<<ds.size()<<" C_masks="<<cs.size()<<" triples="<<triples<<" stage1="<<stage1<<" stage2="<<stage2<<" stage3="<<stage3<<" games="<<games<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;return false;
 }

};
int main(int argc,char**argv){try{
 if(argc<2)throw runtime_error("usage: group_rotation_search group [min-degree max-degree output astart]");Search a(argv[1]);a.selftest();int lo=argc>2?stoi(argv[2]):0,hi=argc>3?stoi(argv[3]):a.m;string path=argc>4?argv[4]:"witness.json";int start=argc>5?stoi(argv[5]):0;return (a.g.abelian?a.enumerate_abelian(lo,hi,path,start):a.enumerate_nonabelian(lo,hi,path,start))?10:0;
 }catch(const exception&e){cerr<<"ERROR "<<e.what()<<endl;return 1;}}
