/* Exact cubic good pencils modulo stabilizer of a primitive quadratic pencil.
   Compile -DPRIME=5 or 7, arguments B_low B_high. */
#define main rational_fourth_unused_main
#include "rational_fourth.cpp"
#undef main
using M=array<int,4>;vector<M> group;
L powp(L a,int n){L z=1;while(n--)z=mul(z,a);return z;}
L transf(L p,const M&m,int d){L a=L(m[1])|(L(m[0])<<4),b=L(m[3])|(L(m[2])<<4),z=0;for(int i=0;i<=d;i++){int c=p>>(4*i)&15;if(c)z=add(z,sc(mul(powp(a,i),powp(b,d-i)),c));}return z;}
vector<L> prod;L coord[4],piv[4];
void coordsetup(vector<L> B){prod={B[0],B[0]<<4,B[1],B[1]<<4};for(int i=0;i<4;i++){L p=prod[i],c=1ull<<(4*i);for(int k=deg(p);k>=0;k--)if(piv[k]){int z=(p>>(4*k))&15;p=sub(p,sc(piv[k],z));c=sub(c,sc(coord[k],z));}assert(p);int k=deg(p),s=iv[lc(p)];piv[k]=sc(p,s);coord[k]=sc(c,s);}for(L p:piv)assert(p);}
int determinant(L p){L c=0;for(int k=deg(p);k>=0;k--){int z=(p>>(4*k))&15;p=sub(p,sc(piv[k],z));c=add(c,sc(coord[k],z));}assert(!p);int a[4];for(int i=0;i<4;i++)a[i]=(c>>(4*i))&15;return (a[0]*a[3]+Q*Q-a[1]*a[2])%Q;}
bool good3(L p,L r){if(!determinant(p))return false;for(int a=0;a<Q;a++)if(!determinant(add(r,sc(p,a))))return false;return true;}
int main(int argc,char**argv){assert(argc==3);setup();geom();auto B=basis({pack(stoul(argv[1])),pack(stoul(argv[2]))});assert(B.size()==2&&deg(B[1])==2&&gcdp(B[0],B[1])==1);coordsetup(B);for(int a=0;a<Q;a++)for(int b=0;b<Q;b++)for(int c=0;c<Q;c++)for(int d=0;d<Q;d++){M m={a,b,c,d};int det=(a*d+Q*Q-b*c)%Q;if(!det)continue;int i=0;while(!m[i])i++;if(m[i]!=1)continue;if(basis({transf(B[0],m,2),transf(B[1],m,2)})==B)group.push_back(m);}set<pair<L,L>> all,seen;auto pp=pts({1,16,256,4096});for(auto [i,j]:planes){L p=pp[i],r=pp[j];if(deg(r)!=3||gcdp(p,r)!=1||!good3(p,r))continue;all.insert({p,r});}int n=0;map<int,int> hist;for(auto [p,r]:all)if(!seen.count({p,r})){set<pair<L,L>> orb;for(auto m:group){auto b=basis({transf(p,m,3),transf(r,m,3)});assert(b.size()==2&&all.count({b[0],b[1]}));orb.insert({b[0],b[1]});}for(auto x:orb)assert(seen.insert(x).second);hist[orb.size()]++;n++;cout<<code(p)<<" "<<code(r)<<" "<<orb.size()<<"\n";}assert(seen==all);cerr<<"q="<<Q<<" B="<<code(B[0])<<","<<code(B[1])<<" group="<<group.size()<<" good="<<all.size()<<" orbits="<<n<<" hist=";for(auto [k,v]:hist)cerr<<k<<":"<<v<<",";cerr<<"\n";}
