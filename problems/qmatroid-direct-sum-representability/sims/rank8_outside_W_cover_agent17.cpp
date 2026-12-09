// Exact independent quotient cover for outside-W directions.
#define FIXED_W_NO_MAIN
#include "rank8_fixed_W_extensions_agent17.cpp"
constexpr int NP=17895697;
uint8_t covered[NP];
int offsets[7];
inline int index7(U x){assert(x&&x<(1ULL<<28));int p=__builtin_ctzll(x)/4;int a=digit(x,p);U y=x>>(4*(p+1));return offsets[p]+scale(y,iv[a]);}
int main(int argc,char**argv){init();kinit();U w=argc>1?strtoull(argv[1],nullptr,0):original_w();int r=argc>2?atoi(argv[2]):4;U rr=combine(r,0);Basis B;assert(B.add(1)&&B.add(w));std::array<U,7> complement;int n=0;for(int j=0;j<9;j++){U x=1ULL<<(4*j);if(B.add(x))complement[n++]=x;}assert(n==7);for(int p=1;p<7;p++)offsets[p]=offsets[p-1]+(1<<(4*(7-p)));assert(offsets[6]+1==NP);std::array<U,4> WU={1,w,rr,mul(rr,w)};Basis C;for(auto u:WU)if(!C.add(u)){std::cout<<"W+rW not direct\n";return 0;}
 int left=NP;long long incidences=0;auto t0=std::chrono::steady_clock::now();for(int k=0;k<KM/3;k++){U t=combine(kexp[k],0);std::array<U,4> qq;for(int j=0;j<4;j++)qq[j]=B.coords(mul(t,WU[j]))>>8;
 U piv[7]{},bs[4]{};int d=0;for(auto x:qq){for(int j=0;j<7;j++)if(int a=digit(x,j)){if(piv[j])x^=scale(piv[j],a);else{piv[j]=scale(x,iv[a]);bs[d++]=x;break;}}}
 U tab[4][16];for(int j=0;j<d;j++)for(int a=0;a<16;a++)tab[j][a]=scale(bs[j],a);for(int p=0;p<d;p++){int total=1<<(4*(d-p-1));for(int a=0;a<total;a++){U x=bs[p];for(int j=p+1;j<d;j++)x^=tab[j][(a>>(4*(j-p-1)))&15];int id=index7(x);assert(id>=0&&id<NP);incidences++;if(!covered[id]){covered[id]=1;left--;}}}
 if((k+1)%10000==0)std::cout<<"classes "<<k+1<<" left "<<left<<"\n";if(!left){std::cout<<"covered at "<<k+1<<" t classes\n";break;}}
 std::cout<<"FINAL w="<<w<<" r="<<r<<" left="<<left<<" incidences="<<incidences<<" time="<<std::chrono::duration<double>(std::chrono::steady_clock::now()-t0).count()<<" sec\n";
 if(left){auto F=make_filters(w,r,complement);int wins=0;if(F.size()==17)masks();for(int p=0;p<7;p++){int total=1<<(4*(6-p));for(int a=0;a<total;a++)if(!covered[offsets[p]+a]){U e=complement[p];int co[7]{};co[p]=1;for(int j=p+1;j<7;j++){co[j]=(a>>(4*(j-p-1)))&15;e^=scale(complement[j],co[j]);}int bad=0;assert(literal(w,e,r,&bad));std::cout<<"outside-W good e="<<e<<"\n";if(F.size()!=17)continue;bool ok=true;for(auto&f:F){int x=0;for(int j=p;j<7;j++)x^=f.f[j][co[j]];if(!good[x]){ok=false;break;}}if(ok){wins++;std::cout<<"WIN e="<<e<<"\n";}}}std::cout<<"full wins "<<wins<<"\n";}
 return 0;
}
