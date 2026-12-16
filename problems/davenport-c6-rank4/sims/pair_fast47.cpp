// Agent 47: optimized cache the affine cross tensor on the first two relation frames.
// This includes the original exact projective filter and changes only the
// linear enumeration. Build next to ternary_inverse47.cpp.
#define main uncached_main47
#include "ternary_inverse47.cpp"
#undef main

void add2(G<36>::Eq &e,const V&a,const V&b,int k){for(int i=0;i<3;i++)if(a[i])for(int j=0;j<3;j++)if(b[j]){int idx=12*i+4*j+k;e[idx]=(e[idx]+a[i]*b[j])%p;}}
bool pairsolve(const Rel&a,const Rel&b,G<36>&g){
 for(int i=0;i<4;i++)for(int j=0;j<4;j++){G<36>::Eq e{};add2(e,a.w[i],b.w[j],i^j);e[36]=(!i&&!j)?inv[2]:0;if(!g.add(e))return false;}
 for(int j=0;j<4;j++)for(int k=0;k<4;k++){G<36>::Eq e{};for(int h=0;h<4;h++)add2(e,a.w[h],b.w[h^j],h^k);e[36]=(!j&&!k);if(!g.add(e))return false;}return true;
}
struct Affine36 {
 int dim=0; array<array<int,37>,36> coef{};
 explicit Affine36(const G<36>&g){
  for(int j=0;j<36;j++)if(!g.piv[j][j])coef[j][dim++]=1;
  for(int j=35;j>=0;j--)if(g.piv[j][j]){
   coef[j][dim]=g.piv[j][36];
   for(int k=j+1;k<36;k++)if(g.piv[j][k])for(int t=0;t<=dim;t++)coef[j][t]=md(coef[j][t]-g.piv[j][k]*coef[k][t]);
  }
 }
};
// Solve the 9 constraints from C's unique relation on the cached affine space.
struct Small {
 int n,rank=0; array<array<int,37>,36> piv; uint64_t used=0;
 explicit Small(int d):n(d){}
 bool add(array<int,37>&e){
  for(int i=0;i<n;i++)if(e[i]){int v=e[i];if((used>>i)&1){for(int j=i+1;j<=n;j++)e[j]=md(e[j]-v*piv[i][j]);e[i]=0;}
   else{int s=inv[v];for(int j=i;j<=n;j++)piv[i][j]=e[j]*s%p;used|=uint64_t(1)<<i;rank++;return true;}}
  return !e[n];
 }
 template<class Callback>void each(Callback f)const{array<int,36>x{};auto rec=[&](auto&&self,int i)->void{if(i<0){f(x);return;}if((used>>i)&1){int v=piv[i][n];for(int j=i+1;j<n;j++)v-=piv[i][j]*x[j];x[i]=md(v);self(self,i-1);}else for(int v=0;v<p;v++){x[i]=v;self(self,i-1);}};rec(rec,n-1);}
};
bool restrictC(const Affine36&a,const R&c,Small&g){for(int ij=0;ij<9;ij++){
 array<int,37> e;for(int t=0;t<=a.dim;t++){int v=0;for(int k=0;k<4;k++)v+=c[k]*a.coef[4*ij+k][t];e[t]=md(t==a.dim?-v:v);}if(!g.add(e))return false;}
 return true;
}
F27 reconstruct(const Affine36&a,const R&c,const array<int,36>&x){F27 f{};int q=0;while(!c[q])q++;for(int ij=0;ij<9;ij++){int k0=0;for(int k=0;k<4;k++)if(k!=q){const auto&u=a.coef[4*ij+k];int v=u[a.dim];for(int t=0;t<a.dim;t++)v+=u[t]*x[t];f[3*ij+k0++]=md(v);}}return f;}
bool special(const R&r){return r[0]==1&&(r[1]==1||r[1]==p-1)&&(r[2]==1||r[2]==p-1)&&(r[3]==1||r[3]==p-1)&&r[1]*r[2]*r[3]%p==p-1;}
bool mean_parallel(const R&r){return r[0]&&((r[1]!=0)+(r[2]!=0)+(r[3]!=0)==1);}
int main(int argc,char**argv){for(int i=1;i<p;i++){for(int j=1;j<p;j++)if(i*j%p==1)inv[i]=j;assert(inv[i]);}
 auto rels=make_rels();bool newfilters=argc>3&&string(argv[3])=="uniform";
 if(newfilters)rels.erase(remove_if(rels.begin(),rels.end(),[](const Rel&r){return mean_parallel(r.a);}),rels.end());
 vector<int>as,bs;for(int i=0;i<(int)rels.size();i++){if(rels[i].a==rels[i].can)as.push_back(i);if(rels[i].a==rels[i].sign)bs.push_back(i);}
 int first=argc>1?atoi(argv[1]):0,last=argc>2?atoi(argv[2]):(int)as.size();if(last<0)last=as.size();if(first<0||last>(int)as.size()||first>last)abort();
 cout<<"prime "<<p<<" rels "<<rels.size()<<" canonicalA "<<as.size()<<" signB "<<bs.size()<<" shard "<<first<<' '<<last<<" uniform "<<newfilters<<endl;
 Counts total;uint64_t pairs=0,consistentPairs=0,skips=0;array<uint64_t,37> hist{};
 #pragma omp parallel for schedule(dynamic,1)
 for(int aa=first;aa<last;aa++){
  const Rel&a=rels[as[aa]];vector<const Rel*> active;for(const auto &c:rels)if(c.can>=a.can&&a.missing+c.missing<=1)active.push_back(&c);sort(active.begin(),active.end(),[](auto x,auto y){return x->sign<y->sign;});Counts cnt;uint64_t pp=0,cp=0,sk=0;array<uint64_t,37> hh{};auto start=chrono::steady_clock::now();
  for(int ib:bs){const Rel&b=rels[ib];if(b.can<a.can||a.missing+b.missing>1)continue;pp++;
   G<36> gs;bool ok=pairsolve(a,b,gs);if(!ok)continue;cp++;Affine36 af(gs);hh[af.dim]++;
   for(auto it=lower_bound(active.begin(),active.end(),b.sign,[](auto x,const R& y){return x->sign<y;});it!=active.end();++it){const Rel&c=**it;if(a.missing+b.missing+c.missing>1)continue;cnt.triples++;
    if(newfilters&&(a.missing+b.missing+c.missing==1)&&(special(a.a)+special(b.a)+special(c.a)==2)){sk++;continue;}
    Small g(af.dim);if(!restrictC(af,c.a,g))continue;cnt.consistent++;
    g.each([&](const array<int,36>&x){cnt.tensors++;auto f=reconstruct(af,c.a,x);if(!fullflat(f,0)||!fullflat(f,1)||!fullflat(f,2))return;cnt.rankfull++;
     auto ms=pairfits(a,b,c,f,cnt);if(ms.empty())return;Counts scratch;auto ns=pairfits(a,c,b,swapBC(f),scratch);for(const auto&m:ms)for(const auto&n:ns)if(actual(a,b,c,f,m,n)){cnt.actual++;cerr<<"SURVIVING ACTUAL SYSTEM"<<endl;}
    });
   }
  }
  #pragma omp critical
  {total.merge(cnt);pairs+=pp;consistentPairs+=cp;skips+=sk;for(int i=0;i<37;i++)hist[i]+=hh[i];cout<<"A "<<aa<<" relation";for(int x:a.a)cout<<' '<<x;cout<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-start).count()<<' ';print(cnt);}
 }
 cout<<"TOTAL (triples counts only consistent A/B pairs) ";print(total);cout<<"cached pairs "<<pairs<<" consistent "<<consistentPairs<<" skipped special "<<skips<<" affine dimensions";for(int i=0;i<37;i++)if(hist[i])cout<<' '<<i<<':'<<hist[i];cout<<endl;return total.actual?1:0;
}
