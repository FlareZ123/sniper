// Exhaustive affine-twisted finite-group three-clique census, C++20.
// Reuses the exact group tables and F(D,E) precomputation, not the old game solver.
#define main translation_search_main
#include "group_rotation_search_agent50.cpp"
#undef main
#include <set>
using Perm=vector<int>;

struct Affine : Search {
 vector<Perm> aut,classes; vector<int> gen,par,genidx,bfs;
 Perm phi,iphi; vector<Mask> perm,iperm; vector<int> fix,img,phasecanon;
 vector<int> pa,pb,idx,sft,rep,ri; vector<Word> AK,AR; vector<int> ao;
 vector<array<Mask,3>> fmask;
 uint64_t units=0,s1=0,s2=0,s3=0,ngames=0;
 Affine(string s):Search(move(s)){enumerate_aut();}
 void enumerate_aut(){
  auto expand=[&](){par.assign(m,-1);genidx.assign(m,-1);bfs={0};par[0]=0;for(size_t k=0;k<bfs.size();k++)for(int j=0;j<(int)gen.size();j++){int y=g.add[bfs[k]][gen[j]];if(par[y]<0){par[y]=bfs[k];genidx[y]=j;bfs.push_back(y);}}};
  expand();while((int)bfs.size()<m){int i=1;while(par[i]>=0)i++;gen.push_back(i);expand();}
  vector<int> im(gen.size());auto rec=[&](auto&&self,int k)->void{
   if(k<(int)gen.size()){for(int a=1;a<m;a++){im[k]=a;self(self,k+1);}return;}
   Perm p(m);for(int x:bfs)if(x)p[x]=g.add[p[par[x]]][im[genidx[x]]];
   int mask=0;for(int x:p)mask|=1<<x;if(mask!=full)return;
   for(int a=0;a<m;a++)for(int b=0;b<m;b++)if(p[g.add[a][b]]!=g.add[p[a]][p[b]])return;
   aut.push_back(p);
  };rec(rec,0);sort(aut.begin(),aut.end());aut.erase(unique(aut.begin(),aut.end()),aut.end());
  set<Perm> done;for(const Perm&p:aut)if(!done.count(p)){classes.push_back(p);for(const Perm&q:aut)done.insert(conj(q,p));}
  if(done.size()!=aut.size())throw runtime_error("automorphism class coverage");
  cout<<"AUT group="<<g.name<<" size="<<aut.size()<<" classes="<<classes.size()<<"\n";
 }
 Perm inverse(const Perm&p)const{Perm q(m);for(int x=0;x<m;x++)q[p[x]]=x;return q;}
 Perm conj(const Perm&q,const Perm&p)const{Perm qi=inverse(q),r(m);for(int x=0;x<m;x++)r[x]=q[p[qi[x]]];return r;}
 Mask image_mask(int a,const Perm&p)const{int b=0;while(a){int x=countr_zero((unsigned)a);a&=a-1;b|=1<<p[x];}return b;}
 void setup(const Perm&p){
  phi=p;iphi=inverse(p);perm.assign(M,0);iperm.assign(M,0);for(int s=1;s<M;s++){int x=countr_zero((unsigned)s);perm[s]=perm[s&(s-1)]|(1<<phi[x]);iperm[s]=iperm[s&(s-1)]|(1<<iphi[x]);}
  fix.clear();img.clear();for(int x=0;x<m;x++){if(phi[x]==x)fix.push_back(x);if(g.abelian)img.push_back(g.add[x][g.neg[phi[x]]]);}sort(img.begin(),img.end());img.erase(unique(img.begin(),img.end()),img.end());
  phasecanon.resize(M);for(int s=0;s<M;s++){int t=s;for(int x:img)t=min(t,int(g.tr[x][s]));phasecanon[s]=t;}
  rep.clear();ri.assign(m,-1);sft.resize(m);vector<int> base(m);for(int x=0;x<m;x++){int r=x;for(int h:fix)r=min(r,g.add[h][x]);base[x]=r;if(r==x){ri[x]=rep.size();rep.push_back(x);}for(int h:fix)if(g.add[h][r]==x){sft[x]=h;break;}}
  pa.clear();pb.clear();for(int i=0;i<3;i++)for(int x:rep)for(int b=0;b<N;b++){pa.push_back(i*m+x);pb.push_back(b);}
  idx.resize(N*N);for(int a=0;a<N;a++)for(int b=0;b<N;b++){int x=a%m,y=g.add[g.neg[sft[x]]][b%m];idx[a*N+b]=(a/m*rep.size()+ri[base[x]])*N+b/m*m+y;}
  AK.resize(pa.size());AR.resize(pa.size());ao.resize(pa.size());
  units=s1=s2=s3=ngames=0;
 }
 int coord(int i,int j,int x)const{return i==1&&j==2?phi[x]:i==2&&j==1?iphi[x]:x;}
 Mask imask(int i,int j,Mask s)const{return i==1&&j==2?perm[s]:i==2&&j==1?iperm[s]:s;}
 void ds_matrix(int a,int b,int c,int (&D)[3][3])const{
  D[0][0]=D[1][1]=D[2][2]=full;D[0][1]=a;D[0][2]=b;D[1][0]=g.inv[a];D[2][0]=g.inv[b];D[1][2]=c;D[2][1]=iperm[g.inv[c]];
 }
 void adj_affine(const int (&D)[3][3]){
  for(int i=0;i<3;i++)for(int x=0;x<m;x++){Word w=0;for(int j=0;j<3;j++)w|=Word(g.tr[coord(i,j,x)][D[i][j]])<<(j*m);nb[i*m+x]=w;}
 }
 bool product_test(int a,int b,int c){
  int d=iperm[g.inv[c]];
  if(!pair(F(a,d),F(b,c)))return false;
  if(!pair(perm[F(g.inv[a],g.inv[b])],F(c,b)))return false;
  return pair(iperm[F(g.inv[b],g.inv[a])],F(d,a));
 }
 bool kernel_affine(int a,int b,int c,bool prune=true){
  int D[3][3];ds_matrix(a,b,c,D);adj_affine(D);
  Mask G[3][3]{};if(prune)for(int i=0;i<3;i++)for(int j=0;j<3;j++)if(i!=j){int h=3-i-j;G[i][j]=g.inv[F(D[i][j],D[h][j])];}
  for(size_t p=0;p<pa.size();p++){
   int x=pa[p],y=pb[p],i=x/m,j=y/m;Word k=all&~(nb[x]|nb[y]);
   if(prune&&i!=j){int h=3-i-j;Mask a1=imask(i,h,g.tr[x%m][G[h][i]]),b1=imask(j,h,g.tr[y%m][G[h][j]]);k&=Word(a1&b1)<<(h*m);}
   if(!k)return false;AK[p]=k;AR[p]=reach(k);ao[p]=p;
  }
  sort(ao.begin(),ao.end(),[&](int a,int b){return popcount(AK[a])<popcount(AK[b]);});
  bool changed=true;while(changed){changed=false;
   for(int p:ao){Word old=AK[p],k=old;
    for(Word xx=nb[pa[p]];xx;xx&=xx-1){int x=countr_zero(xx),sh=sft[x%m];const int* base=&idx[x*N];
     for(Word yy=nb[pb[p]];yy;yy&=yy-1){int y=countr_zero(yy);Word r=AR[base[y]];k&=sh?g.translate(r,sh):r;if(!k)return false;}
    }if(k!=old){AK[p]=k;AR[p]=reach(k);changed=true;}
   }
  }return true;
 }
 bool independent_full(){
  vector<Word> k(N*N),r(N*N),next(N*N);for(int a=0;a<N;a++)for(int b=0;b<N;b++){int p=a*N+b;k[p]=all&~(nb[a]|nb[b]);if(!k[p])return false;}
  while(true){for(int p=0;p<N*N;p++)r[p]=reach(k[p]);bool change=false;
   for(int a=0;a<N;a++)for(int b=0;b<N;b++){int p=a*N+b;Word w=k[p];for(Word xx=nb[a];xx;xx&=xx-1){int x=countr_zero(xx);for(Word yy=nb[b];yy;yy&=yy-1){int y=countr_zero(yy);w&=r[x*N+y];if(!w)return false;}}next[p]=w;change|=w!=k[p];}
   if(!change)return true;k.swap(next);
  }
 }
 void verify_save(int a,int b,int c,const string&path){
  if(!kernel_affine(a,b,c,false)||!independent_full()||!kernel_affine(a,b,c,true))throw runtime_error("positive mismatch");
  ofstream out(path);if(!out)throw runtime_error("output");out<<"{\"order\":"<<N<<",\"group\":\""<<g.name<<"\",\"phi\":[";for(int i=0;i<m;i++){if(i)out<<',';out<<phi[i];}out<<"],\"relations\":["<<a<<','<<b<<','<<c<<"],\"adjacency_closed\":[";
  for(int x=0;x<N;x++){if(x)out<<',';out<<nb[x];}out<<"],\"clique_parts\":[";for(int x=0;x<N;x++){if(x)out<<',';out<<x/m;}out<<"],\"losing_robber_masks\":[";bool first=true;
  for(int x=0;x<N;x++)for(int y=x;y<N;y++){if(!first)out<<',';first=false;Word w=AK[idx[x*N+y]];out<<g.translate(w,sft[x%m]);}out<<"]}\n";
 }
 void selftest(int seed){
  mt19937_64 rng(501217+m*100+seed);for(int s=0;s<100;s++){int a=rng()%M,b=rng()%M,c=rng()%M;if(s%2==0){auto sparse=[&](){int d=0;for(int k=0;k<2+(s%4);k++)d|=1<<(rng()%m);return d;};a=sparse();b=sparse();c=sparse();}
   bool x=kernel_affine(a,b,c,true),y=kernel_affine(a,b,c,false),z=independent_full();if(x!=y||x!=z||(z&&!product_test(a,b,c)))throw runtime_error("oracle mismatch");
   for(int u=0;u<N;u++)for(int v=0;v<N;v++)if(bool(nb[u]>>v&1)!=bool(nb[v]>>u&1))throw runtime_error("asymmetric graph");
   for(int h:fix)for(int u=0;u<N;u++)if(g.translate(nb[u],h)!=nb[u/m*m+g.add[h][u%m]])throw runtime_error("bad quotient automorphism");
  }
 }
 bool run_class(int ci,const string&path,int lo,int hi){
  setup(classes[ci]);selftest(ci);auto start=chrono::steady_clock::now();vector<int> ds,cs,as;
  for(int d=0;d<M;d++)if(lo<=popcount((unsigned)d)&&popcount((unsigned)d)<=hi){if(g.rcanonical[d]==d)ds.push_back(d);if(!g.abelian||g.canonical[d]==d)cs.push_back(d);}
  vector<Perm> cent;for(const auto&q:aut)if(conj(q,phi)==phi)cent.push_back(q);
  for(int a:ds){bool ok=true;for(const auto&q:cent)if(g.rcanonical[image_mask(a,q)]<a){ok=false;break;}if(ok)as.push_back(a);}
  vector<vector<int>> phases(M);if(g.abelian)for(int c:cs){for(int t=0;t<m;t++)phases[c].push_back(phasecanon[g.tr[t][c]]);sort(phases[c].begin(),phases[c].end());phases[c].erase(unique(phases[c].begin(),phases[c].end()),phases[c].end());}
  for(size_t ia=0;ia<as.size();ia++){int a=as[ia],da=popcount((unsigned)a);for(int b:ds){int db=popcount((unsigned)b);if(da>db)continue;
   Mask f1=perm[F(g.inv[a],g.inv[b])],f2=iperm[F(g.inv[b],g.inv[a])];for(int c:cs){if(db>popcount((unsigned)c)||(a!=0)+(b!=0)+(c!=0)<2)continue;units++;
    if(!pair(f1,F(c,b)))continue;s1++;int d=iperm[g.inv[c]];
    if(!pair(f2,F(d,a)))continue;s2++;
    if(!pair(F(a,d),F(b,c)))continue;s3++;
    if(g.abelian){for(int cc:phases[c]){ngames++;if(kernel_affine(a,b,cc)){verify_save(a,b,cc,path);cout<<"FOUND class="<<ci<<" A="<<a<<" B="<<b<<" C="<<cc<<"\n";return true;}}}
    else{ngames++;if(kernel_affine(a,b,c)){verify_save(a,b,c,path);cout<<"FOUND class="<<ci<<" A="<<a<<" B="<<b<<" C="<<c<<"\n";return true;}}
   }
  }if(ia%20==0)cout<<"progress group="<<g.name<<" class="<<ci<<" ia="<<ia<<"/"<<as.size()<<" units="<<units<<" games="<<ngames<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;}
  cout<<"COMPLETE group="<<g.name<<" class="<<ci<<" phi=";for(int x:phi)cout<<x<<',';cout<<" fix="<<fix.size()<<" centralizer="<<cent.size()<<" A_reps="<<as.size()<<" B_reps="<<ds.size()<<" C_reps="<<cs.size()<<" units="<<units<<" stage1="<<s1<<" stage2="<<s2<<" stage3="<<s3<<" games="<<ngames<<" seconds="<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<endl;return false;
 }
};
int main(int argc,char**argv){try{
 if(argc<2)throw runtime_error("usage: affine_rotation_search group [class=-1] [min-degree=0] [max-degree=m] [witness.json]");Affine A(argv[1]);int ci=argc>2?stoi(argv[2]):-1,lo=argc>3?stoi(argv[3]):0,hi=argc>4?stoi(argv[4]):A.m;string path=argc>5?argv[5]:"affine-witness.json";
 if(ci>=0){if(ci>=(int)A.classes.size())throw runtime_error("class index");return A.run_class(ci,path,lo,hi)?10:0;}
 Perm identity(A.m);iota(identity.begin(),identity.end(),0);for(int i=0;i<(int)A.classes.size();i++)if(A.classes[i]!=identity&&A.run_class(i,path,lo,hi))return 10;
 cout<<"ALL NONIDENTITY CLASSES COMPLETE group="<<A.g.name<<endl;return 0;
}catch(const exception&e){cerr<<"ERROR "<<e.what()<<endl;return 1;}}
