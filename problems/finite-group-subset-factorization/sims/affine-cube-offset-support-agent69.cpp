#define main pure_scalar_quadratic_replay
#include "affine-cube-quadratic-agent69.cpp"
#undef main
long long otested=0,passed=0,ozero=0,olarge=0,nokernel=0,kerneltests=0;
int MT[128][128],inv[128];map<U,int> kindex;vector<array<U,128>> scaled;
void initextra(){for(int i=0;i<128;i++)for(int j=0;j<128;j++){MT[i][j]=mul(i,j);if(MT[i][j]==1)inv[i]=j;}for(U u:kernels[0]){kindex[u]=scaled.size();array<U,128> row{};for(int a=1;a<128;a++)for(int x:points(u))row[a]|=bit(MT[a][x]);scaled.push_back(row);}}
U xorshift(U u,int b){static const U masks[7]={U(0x5555555555555555ull)|(U(0x5555555555555555ull)<<64),U(0x3333333333333333ull)|(U(0x3333333333333333ull)<<64),U(0x0f0f0f0f0f0f0f0full)|(U(0x0f0f0f0f0f0f0f0full)<<64),U(0x00ff00ff00ff00ffull)|(U(0x00ff00ff00ff00ffull)<<64),U(0x0000ffff0000ffffull)|(U(0x0000ffff0000ffffull)<<64),U(0x00000000ffffffffull)|(U(0x00000000ffffffffull)<<64),U(0xffffffffffffffffull)};
 for(int i=0;i<7;i++)if(b>>i&1){int s=1<<i;U m=masks[i];u=((u&m)<<s)|((u&~m)>>s);}return u;}
int vals[Q][8];U allowed[8][8];
U gooddelta(const Model&m,int i,int j,const array<U,128>&su){U ok=~U(0);for(int h=0;h<Q;h++){int a=inv[m.a[h]];ok&=~xorshift(su[a],MT[a][vals[h][i]^vals[h][j]]);if(!ok)break;}return ok;}
bool full(const Model&m,const vector<int>&J,const array<int,3>&ds,const ZF&z,U u,int firstdim,int w){++kerneltests;const auto&su=scaled[kindex[u]];
 for(int i=0;i<8;i++)for(int j=i+1;j<8;j++){if((i^j)==(1<<firstdim))allowed[i][j]=bit(w);else if(!(allowed[i][j]=gooddelta(m,i,j,su)))return false;allowed[j][i]=allowed[i][j];}
 for(int second=0;second<3;second++)if(second!=firstdim){int third=3-firstdim-second;int a=1<<firstdim,b=1<<second,c=1<<third;int scale=inv[m.a[ds[third]]];
  for(int w2=0;w2<2;w2++)for(int A=0;A<128;A++){
   if(!(allowed[0][b]&bit(A^w2))||!(allowed[c][b|c]&bit(MT[scale][A]^w2)))continue;
   U cs=allowed[0][c];for(int C:points(cs)){int r[8];for(int i=0;i<8;i++)r[i]=((i&a)?w:0)^((i&b)?(w2^((i&c)?MT[scale][A]:A)):0)^((i&c)?C:0);
    bool ok=true;for(int i=0;i<8&&ok;i++)for(int j=i+1;j<8;j++)if(!(allowed[i][j]&bit(r[i]^r[j]))){ok=false;break;}
    if(ok){cout<<"WITNESS order "<<firstdim<<" "<<second<<" "<<third<<" central "<<w<<" "<<w2<<" 0 A "<<A<<" C "<<C<<" U";for(int x:points(u))cout<<" "<<x;cout<<"\nR";for(int h:points(z.z))cout<<" "<<h;cout<<"\nf";for(int x:z.f)cout<<" "<<x;cout<<"\n";return true;}
   }
  }
 }return false;}
bool checkfirst(const Model&m, const vector<int>&J,const array<int,3>&ds,const ZF&z,int tt,int firstdim,int w,U&kernel){U D=0;for(int h=0;h<Q;h++)for(int i=0;i<8;i++){int x=(h-J[i]+Q)%Q;vals[h][i]=z.f[x]^((z.z&bit(x))?m.a[h]:0);}for(int h=0;h<Q;h++){for(int i=0;i<8;i++)if(!(i>>firstdim&1)){int x=vals[h][i]^vals[h][i^(1<<firstdim)]^(w?m.a[h]:0);if(!x||x==tt){++ozero;return false;}D|=bit(x);}if(pc(D)>112){++olarge;return false;}}
 for(U u:kernels[tt])if(!(u&D)){++passed;if(full(m,J,ds,z,u,firstdim,w)){kernel=u;return true;}}++nokernel;return false;}
vector<U> supports(int dim){set<U> us={bit(0)};for(int d=0;d<dim;d++){set<U> next;for(U u:us)for(int v=1;v<128;v++)if(!(u&bit(v))){U t=u,z=u;while(z){int i=first(z);z^=bit(i);t|=bit(i^v);}next.insert(t);}us.swap(next);}set<U> orbs;for(U u:us){U best=u;for(int x=1;x<128;x++){U w=0;for(int y:points(u))w|=bit(mul(x,y));best=min(best,w);}orbs.insert(best);}vector<U> res;for(U u:orbs){set<U> cosets;for(int x=0;x<128;x++){U w=0;for(int y:points(u))if((x^y)!=0)w|=bit(x^y);cosets.insert(w);}for(U w:cosets)if(w)res.push_back(w);}cerr<<"dim="<<dim<<" subspaces="<<us.size()<<" orbits="<<orbs.size()<<" supports="<<res.size()<<"\n";return res;}
int main(int argc,char**argv){initfield();initextra();auto cs=cubes();int lo=atoi(argv[1]),hi=atoi(argv[2]),dim=atoi(argv[3]);auto ss=supports(dim);if(argc>4){int k=atoi(argv[4]);ss.erase(remove_if(ss.begin(),ss.end(),[&](U x){return pc(x)!=k;}),ss.end());}for(int id=lo;id<hi;id++){auto ds=cs[id];vector<int> J;for(int k=0;k<8;k++){int s=0;for(int i=0;i<3;i++)if(k>>i&1)s+=ds[i];J.push_back(s%Q);}for(int g:reps){Model m(ds,J,g);array<int,128> logs{};for(int h=0;h<Q;h++)logs[m.a[h]]=h;for(U ss0:ss){ZF z{};int tt=0;for(int x:points(ss0)){int h=logs[x];z.z|=bit(h);tt^=m.t[h];for(int i=0;i<Q;i++)z.f[i]^=m.f[h][i];}for(int firstdim=0;firstdim<3;firstdim++)for(int w=0;w<2;w++){U kernel;++otested;if(checkfirst(m,J,ds,z,tt,firstdim,w,kernel)){cout<<"SURVIVOR "<<id<<" g "<<g<<" first "<<firstdim<<" w "<<w<<" R";for(int x:points(ss0))cout<<" "<<x;cout<<" U";for(int x:points(kernel))cout<<" "<<x;cout<<"\n";return 0;}}}}
if(id%10==0)cout<<"PROGRESS "<<id<<" tested="<<otested<<" passed="<<passed<<" kernels="<<kerneltests<<"\n"<<flush;
}cout<<"END tested="<<otested<<" passed="<<passed<<" zero="<<ozero<<" large="<<olarge<<" nokernel="<<nokernel<<" kernels="<<kerneltests<<"\n";
}
