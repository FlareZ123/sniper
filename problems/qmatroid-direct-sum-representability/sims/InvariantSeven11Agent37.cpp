// g++ -std=c++20 -O3 InvariantSeven11Agent37.cpp -o sieve; ./sieve 0; ./sieve 1
#include "InvariantSeven11Field37.h"
constexpr int K=5, MLOW=powi(Q,3), MHIGH=powi(Q,4);
using Small=uint32_t;
constexpr Small EVEN=0x0F0F0F, ODD=0x000F0F, GUARD=0x808080, BASE=0x010101;
Small red8(Small z){Small m=((z+(128-Q)*BASE)&GUARD)>>7;return z-m*Q;}
Small sa5(Small x,Small y){return (red8((x&EVEN)+(y&EVEN))&EVEN)|((red8(((x>>4)&ODD)+((y>>4)&ODD))&ODD)<<4);}
array<array<Small,256>,Q>scsmall;
Small ss5(Small x,int k){return scsmall[k][x&255]|(scsmall[k][(x>>8)&255]<<8)|(scsmall[k][(x>>16)&15]<<16);}
Small su5(Small x,Small y){return sa5(x,ss5(y,Q-1));}
int cf5(Small x,int j){return (x>>(4*j))&15;}
Small srow(const array<int,5>&r){Small x=0;for(int j=0;j<K;j++)x|=Small(r[j])<<(4*j);return x;}
void smallsetup(){for(int k=0;k<Q;k++)for(int x=0;x<256;x++)scsmall[k][x]=((x&15)*k%Q)|(((x>>4)*k%Q)<<4);}
struct Cond{int mu,d;array<array<Small,5>,7>coef;};
using Mat=array<Small,5>;
struct Raw{array<int,14>r;array<int,18>rel;};
Cond condition(int k,int mu){int o=1-k;int g=generators[k],h=generators[o];int b=frob(g);array<Codes,9>V{};Codes v={0,g,b};for(int j=0;j<3;j++,v=fc(v))V[j]=v;v={0,h,0};for(int j=0;j<3;j++,v=fc(v))V[3+j]=v;v={0,0,h};for(int j=0;j<3;j++,v=fc(v))V[6+j]=v;
 array<array<int,7>,18>C{};for(int j=0;j<3;j++){for(int z=0;z<3;z++)C[j][z]=frob(g,(z+j)%7);for(int z=0;z<2;z++){C[3+j][3+z]=frob(h,(1+z+j)%7);C[6+j][5+z]=frob(h,(1+z+j)%7);}}for(int j=0;j<9;j++)for(int z=0;z<7;z++)C[9+j][z]=mul(mu,C[j][z]);
 array<Raw,14>piv{};array<bool,14>seen{};vector<array<int,18>>deps;
 for(int j=0;j<18;j++){auto z=V[j%9];if(j>=9)for(auto&x:z)x=mul(x,mu);Raw r{};auto a=digs(z[1]),b=digs(z[2]);copy(a.begin(),a.end(),r.r.begin());copy(b.begin(),b.end(),r.r.begin()+7);r.rel[j]=1;bool indep=false;for(int i=0;i<14;i++){int c=r.r[i];if(!c)continue;if(!seen[i]){int u=si[c];for(auto&v:r.r)v=sm[v][u];for(auto&v:r.rel)v=sm[v][u];piv[i]=r;seen[i]=true;indep=true;break;}for(int l=0;l<14;l++)r.r[l]=sa[r.r[l]][sn[sm[c][piv[i].r[l]]]];for(int l=0;l<18;l++)r.rel[l]=sa[r.rel[l]][sn[sm[c][piv[i].rel[l]]]];}if(!indep)deps.push_back(r.rel);}
 Cond out{mu,int(deps.size()),{}};if(out.d>5)return out;
 auto lam=digs(mu);int lp=1;while(!lam[lp])lp++;int invlp=si[lam[lp]];
 for(int h=0;h<7;h++)for(int r=0;r<out.d;r++){int a=0;for(int j=0;j<18;j++)a=add(a,scale(C[j][h],deps[r][j]));auto z=digs(a);int c=sm[z[lp]][invlp];array<int,5>w{};int ix=0;for(int j=1;j<7;j++)if(j!=lp)w[ix++]=sa[z[j]][sn[sm[c][lam[j]]]];out.coef[h][r]=srow(w);}return out;}
bool good5(const Mat&a,const Mat&b,int d){Small piv[5]{};for(int i=0;i<d;i++){Small x=sa5(a[i],b[i]);while(x){int j=countr_zero(x)/4;int c=cf5(x,j);if(!piv[j]){piv[j]=ss5(x,si[c]);break;}x=su5(x,ss5(piv[j],c));}if(!x)return false;}return true;}
void maketable(vector<Mat>&tab,const Cond&c,int from,int n){tab[0]={};int len=1;for(int j=from;j<from+n;j++){for(int k=1;k<Q;k++){Mat r{};for(int i=0;i<c.d;i++)r[i]=ss5(c.coef[j][i],k);for(int u=0;u<len;u++)for(int i=0;i<c.d;i++)tab[k*len+u][i]=sa5(tab[u][i],r[i]);}len*=Q;}}
B normalized(int k,int code){int o=1-k;int g=generators[k],h=generators[o];int co[7];for(int j=0;j<7;j++,code/=Q)co[j]=code%Q;int a=0,c=0,d=0;for(int j=0;j<3;j++)a=add(a,scale(frob(g,j),co[j]));for(int j=0;j<2;j++){c=add(c,scale(frob(h,j+1),co[3+j]));d=add(d,scale(frob(h,j+1),co[5+j]));}B ret{};ret[0]={1,0,0};Codes v={a,g,frob(g)};for(int j=0;j<3;j++,v=fc(v))ret[1+j]=v;v={c,h,0};for(int j=0;j<3;j++,v=fc(v))ret[4+j]=v;v={d,0,h};for(int j=0;j<3;j++,v=fc(v))ret[7+j]=v;return ret;}
int main(int argc,char**argv){auto st=chrono::steady_clock::now();setup();smallsetup();orbits();components_setup();int orientation=argc>1?atoi(argv[1]):0;int shard=argc>2?atoi(argv[2]):0,shards=argc>3?atoi(argv[3]):1;vector<Cond>cs;array<int,19>hist{};for(int mu:reps){auto c=condition(orientation,mu);hist[c.d]++;if(c.d>5){cout<<"IMPOSSIBLE d="<<c.d<<" mu="<<mu<<endl;return 0;}cs.push_back(c);}cerr<<"d histogram ";for(int i=0;i<19;i++)if(hist[i])cerr<<i<<":"<<hist[i]<<" ";cerr<<endl;sort(cs.begin(),cs.end(),[](auto&a,auto&b){return a.d>b.d;});vector<int>live;for(int x=1;x<E;x++){int z=x;while(z%Q==0)z/=Q;if(z%Q==1&&x%shards==shard)live.push_back(x);}cerr<<"start live="<<live.size()<<" orientation="<<orientation<<" setup="<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;
 for(int j=0;j<min(10,int(cs.size()));j++){auto&c=cs[j];vector<Mat>lo(MLOW),hi(MHIGH);maketable(lo,c,0,3);maketable(hi,c,3,4);for(int idx=1;idx<50;idx++){auto b=normalized(orientation,idx);array<R,N>piv{};bool truth=true;for(auto v:b)if(!rankadd(row(v),piv))truth=false;for(auto v:b)if(!rankadd(multrow(v,c.mu),piv))truth=false;bool pred=good5(lo[idx%MLOW],hi[idx/MLOW],c.d);assert(pred==truth);}}
 vector<Mat>lo(MLOW),hi(MHIGH);int no=0;for(auto&c:cs){maketable(lo,c,0,3);maketable(hi,c,3,4);size_t n=0;for(int x:live)if(good5(lo[x%MLOW],hi[x/MLOW],c.d))live[n++]=x;live.resize(n);no++;if(no%20==0||live.size()<20)cout<<"orientation="<<orientation<<" tests="<<no<<" live="<<live.size()<<" elapsed="<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;if(live.empty())return 0;if(live.size()<20)for(int x:live){auto b=normalized(orientation,x);if(score(b)==0){cout<<"WITNESS orientation="<<orientation<<" code="<<x<<" basis=";for(auto v:b)cout<<v[0]<<","<<v[1]<<","<<v[2]<<";";cout<<endl;orbits(false);assert(score(b)==0);cout<<"FULL PASS "<<reps.size()<<endl;return 0;}}}
 for(int x:live){auto b=normalized(orientation,x);assert(score(b)==0);cout<<"WITNESS code="<<x<<" basis=";for(auto v:b)cout<<v[0]<<","<<v[1]<<","<<v[2]<<";";cout<<endl;}cerr<<"done"<<endl;}
