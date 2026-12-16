// Exhaustive restricted aligned-game test on regular group-orbit cores.
// Include the earlier group enumeration primitives without its main.
#define main translation_search_main
#include "group_rotation_search_agent50.cpp"
#undef main

struct AlignedSearch: Search {
 uint64_t positive=0;
 using Search::Search;
 bool aligned(int A,int B,int C,bool rotation=true){
  adj(A,B,C);int ds[3][3]={{full,A,B},{g.inv[A],full,C},{g.inv[B],g.inv[C],full}};
  vector<int> pairs;
  for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i!=j)for(int t=0;t<m;t++){
   int p=ix(i,j,t);K[p]=all&~(nb[i*m]|nb[j*m+t]);
   if(rotation){int h=3-i-j;Mask a=F(ds[h][i],ds[j][i]),b=F(ds[h][j],ds[i][j]);K[p]&=Word(g.inv[a]&g.tr[t][g.inv[b]])<<(h*m);}
   if(!K[p])return false;
   R[p]=reach(K[p]);pairs.push_back(p);
  }
  sort(pairs.begin(),pairs.end(),[&](int a,int b){return popcount(K[a])<popcount(K[b]);});
  bool changed=true;
  while(changed){changed=false;
   for(int p:pairs){int i=p/(3*m),j=(p/m)%3,t=p%m;Word old=K[p],cur=old;
    for(Word xx=nb[i*m];xx;xx&=xx-1){int x=countr_zero(xx),u=x%m,ip=x/m;
     for(Word yy=nb[j*m+t];yy;yy&=yy-1){int y=countr_zero(yy),jp=y/m,v=y%m;
      if(ip==jp)continue; // Never require a response to a merger of cops.
      if((ip==i&&jp==j)||(ip==j&&jp==i))continue; // Vacancy unchanged, all pairs nonempty; robber may traverse its own clique.
      int q=ix(ip,jp,g.add[g.neg[u]][v]);cur &= g.translate(R[q],u);if(!cur)return false;
     }
    }
    if(cur!=old){K[p]=cur;R[p]=reach(cur);changed=true;}
   }
  }
  return true;
 }
 // Independent unquotiented, unpruned, synchronous aligned oracle.
 bool oracle(int A,int B,int C){
  adj(A,B,C);vector<Word> k(N*N),r(N*N),next(N*N);for(int a=0;a<N;a++)for(int b=0;b<N;b++)if(a/m!=b/m){int p=a*N+b;k[p]=all&~(nb[a]|nb[b]);if(!k[p])return false;}
  while(true){for(int p=0;p<N*N;p++)r[p]=reach(k[p]);bool change=false;
   for(int a=0;a<N;a++)for(int b=0;b<N;b++)if(a/m!=b/m){int p=a*N+b;Word w=k[p];for(Word xx=nb[a];xx;xx&=xx-1){int x=countr_zero(xx);for(Word yy=nb[b];yy;yy&=yy-1){int y=countr_zero(yy);if(x/m==y/m)continue;w&=r[x*N+y];if(!w)return false;}}next[p]=w;change|=w!=k[p];}
   if(!change)return true;k.swap(next);
  }
 }
 void test(){
  mt19937_64 rng(501219+m);for(int s=0;s<300;s++){int a=rng()%M,b=rng()%M,c=rng()%M;if(s%2==0){auto sparse=[&](){int d=0;for(int k=0;k<2+(s%3);k++)d|=1<<(rng()%m);return d;};a=sparse();b=sparse();c=sparse();}bool x=aligned(a,b,c,true),y=aligned(a,b,c,false),z=oracle(a,b,c);if(x!=y||x!=z)throw runtime_error("aligned oracle mismatch");}
  if(g.name=="13"){int D=1+2+16+64;if(!aligned(D,g.inv[D],D,true)||!oracle(D,g.inv[D],D))throw runtime_error("known39 aligned failed");}
  cout<<"ALIGNED_SELFTEST_PASS "<<g.name<<endl;
 }
 bool pass(int a,int b,int c){
  if(!aligned(a,b,c))return false;
  positive++;bool full=kernel(a,b,c); // Independent full-game test is diagnostic only.
  if(positive<=20){if(!oracle(a,b,c))throw runtime_error("positive aligned oracle mismatch");cout<<"ALIGNED_POSITIVE "<<g.name<<" "<<a<<" "<<b<<" "<<c<<" full="<<full<<endl;}
  return true;
 }
 void run(){
  auto start=chrono::steady_clock::now();vector<int> ds,cs;
  for(int d=0;d<M;d++)if(2<=popcount((unsigned)d)&&popcount((unsigned)d)<=m-2){if((g.abelian?g.canonical[d]:g.rcanonical[d])==d)ds.push_back(d);if(!g.abelian||g.canonical[d]==d)cs.push_back(d);}
  for(int ia=0;ia<(int)ds.size();ia++){int a=ds[ia];for(int ib=ia;ib<(int)ds.size();ib++){int b=ds[ib];Mask fa=F(g.inv[a],g.inv[b]),fb=F(g.inv[b],g.inv[a]);for(int c:cs){triples++;
   if(!pair(fa,F(c,b)))continue;stage1++;
   if(!pair(fb,F(g.inv[c],a)))continue;stage2++;
   if(!pair(F(a,g.inv[c]),F(b,c)))continue;stage3++;
   if(g.abelian){vector<int> v;for(int t=0;t<m;t++)v.push_back(g.tr[t][c]);sort(v.begin(),v.end());v.erase(unique(v.begin(),v.end()),v.end());for(int d:v){games++;pass(a,b,d);}}
   else{games++;pass(a,b,c);}
  }}if(ia%40==0)cout<<"ALIGNED_PROGRESS "<<g.name<<" "<<ia<<"/"<<ds.size()<<" triples="<<triples<<" games="<<games<<" positive="<<positive<<endl;}
  cout<<"ALIGNED_COMPLETE "<<g.name<<" triples="<<triples<<" stage1="<<stage1<<" stage2="<<stage2<<" stage3="<<stage3<<" games="<<games<<" positive="<<positive<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;
 }
};
int main(int argc,char**argv){try{if(argc!=2)throw runtime_error("usage: aligned_group_agent50 GROUP");AlignedSearch s(argv[1]);s.test();s.run();return 0;}catch(const exception&e){cerr<<"ERROR "<<e.what()<<endl;return 1;}}
