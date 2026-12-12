#define main dual_sat_main
#include "dual_saturation83.cpp"
#undef main
#include <fstream>
using K4=array<M,4>;
struct Pair {Mask V; M D; auto operator<=>(const Pair&)const=default;};
array<int,4> basis(Mask V){int a=__builtin_ctz(V&~1u),b=__builtin_ctz(V&~1u&~(1u<<a));int c=__builtin_ctz(65535^V);int d=__builtin_ctz(65535^add(V,c));return {a,b,c,d};}
M fromcols(array<int,4> v,array<int,4> w){M m=0;array<int,16> x{},y{};for(int j=0;j<4;j++)for(int i=0;i<(1<<j);i++){x[i+(1<<j)]=x[i]^v[j];y[i+(1<<j)]=y[i]^w[j];}for(int j=0;j<4;j++){auto p=find(x.begin(),x.end(),1<<j);assert(p!=x.end());m|=y[p-x.begin()]<<(4*j);}return m;}
K4 Fbasis(Pair p){auto v=basis(p.V);K4 f{};for(int i=0;i<4;i++)f[i]=fromcols(v,{0,0,1<<i,act(p.D,1<<i)});return f;}
M tr(M a){M r=0;for(int i=0;i<4;i++)for(int j=0;j<4;j++)r|=((a>>(4*i+j))&1)<<(4*j+i);return r;}
int km[65536],lm[65536];
vector<M> span(vector<M> const&b){vector<M>s{0};for(M a:b){int n=s.size();for(int i=0;i<n;i++)s.push_back(a^s[i]);}return s;}
bool orth(M a,vector<M> const& b){for(M z:b)if(__builtin_parity(a&z))return false;return true;}
struct State{int r=0,l=0,k=0;};
bool extend(vector<M>const&s,M a,State &t){for(M b:s){M z=a^b;if(rk[z]<2||(t.r&km[z])||(t.l&lm[z]))return false;t.r|=km[z];t.l|=lm[z];t.k+=rk[z]==2;if(t.k>2)return false;}return true;}
long long nodes[5],complete,ns4,kept[3];ofstream out;
array<M,3> RR;Pair PP;int tid,oid;
void rec(int d,vector<M>const&s,State st,vector<M>const& lifts,vector<M>const& opts,vector<M>& bas){nodes[d]++;if(d==4){assert(s.size()==32&&st.r==65534&&st.l==65534);complete++;bool has4=false;for(int a=1;a<32;a++){bool ok=true;for(int i=1;i<32;i++)if(!__builtin_parity(a&i)&&rk[s[i]]!=4){ok=false;break;}if(ok){has4=true;break;}}if(has4){ns4++;return;}kept[st.k]++;out<<tid<<" "<<oid<<" "<<st.k<<" "<<PP.V<<" "<<PP.D;for(M r:RR)out<<" "<<r;for(M b:bas)out<<" "<<b;out<<"\n";return;}
 for(M x:opts){M a=lifts[d]^x;State t=st;if(!extend(s,a,t))continue;vector<M>q=s;for(M b:s)q.push_back(a^b);bas.push_back(a);rec(d+1,q,t,lifts,opts,bas);bas.pop_back();}}
int main(int argc,char**argv){assert(argc==2);for(int m=0;m<65536;m++){int im=0;for(int p=0;p<16;p++){int y=act(m,p);im|=1<<y;if(p&&!y)km[m]|=1<<p;}rk[m]=__builtin_ctz(__builtin_popcount(im));if(rk[m]==4){GL.push_back(m);for(int i=0;i<4;i++)for(int p=0;p<16;p++)if(act(m,p)==(1<<i))inv[m]|=p<<(4*i);}}for(int m=0;m<65536;m++)lm[m]=km[tr(m)];for(M D:GL)if(rk[D^I]==4)good.push_back(D);assert(good.size()==5824);out.open(argv[1]);assert(out);
 vector<pair<int,int>> types{{4698,9135},{4698,9149},{4698,9644},{4698,10141},{4698,10158},{4699,9189},{4699,9686}};set<Mask> planes;for(int a=1;a<16;a++)for(int b=a+1;b<16;b++)planes.insert(plane(a,b));assert(planes.size()==35);
 tid=0;for(auto [A,B]:types){array<M,8>R{0,I,M(A),M(A^I),M(B),M(B^I),M(B^A),M(B^A^I)};RR={I,M(A),M(B)};set<Pair> S;for(Mask V:planes){auto [a,b,c,d]=basis(V);for(M D:good){bool ok=true;for(int i=1;i<8;i++){int h=act(R[i],a),j=act(R[i],b),l=act(R[i],c),m=act(R[i],d);Mask z=add(add(plane(h,j),act(D,h)),act(D,j));if(z>>(m^act(D,l))&1){ok=false;break;}}if(ok)S.insert({V,D});}}
 vector<pair<M,M>> stab;set<M> rs(R.begin(),R.end());for(M m:R)if(m)for(M L:GL){M N=mm(inv[m],inv[L]);bool ok=true;for(M r:R)if(!rs.count(mm(mm(L,r),N))){ok=false;break;}if(ok)stab.emplace_back(L,N);}cout<<"R type "<<tid<<" raw "<<S.size()<<" stabilizer "<<stab.size()<<"\n";oid=0;
 while(!S.empty()){Pair p=*S.begin();auto f=Fbasis(p);set<Pair> orb;for(auto [L,N]:stab){M Ni=inv[N];auto v=basis(p.V);Mask V=plane(act(Ni,v[0]),act(Ni,v[1]));auto w=basis(V);array<int,16> t{};for(M a:span(vector<M>(f.begin(),f.end()))){M z=mm(mm(L,a),N);assert(!act(z,w[0])&&!act(z,w[1]));t[act(z,w[2])]=act(z,w[3]);}M D=0;for(int i=0;i<4;i++)D|=t[1<<i]<<(4*i);assert(rk[D]==4&&rk[D^I]==4);orb.insert({V,D});}for(auto q:orb)assert(S.erase(q)==1);
 PP=p;vector<M> dual{RR[0],RR[1],RR[2]};dual.insert(dual.end(),f.begin(),f.end());auto ds=span(dual);assert(ds.size()==128);int a2=0;for(M z:ds)if(z&&rk[z]==2)a2++;assert(a2==15);
 // Primal U=V^perp, Sx=(R+F_U)^perp, S_U=words vanishing U.
 Mask U=0;for(int u=0;u<16;u++){bool ok=true;for(int v=0;v<16;v++)if((p.V>>v&1)&&__builtin_parity(u&v))ok=false;if(ok)U|=1<<u;}assert(__builtin_popcount(U)==4);
 vector<M> sx,su;for(int m=0;m<65536;m++)if(orth(m,dual)){sx.push_back(m);if((km[m]|1)==((km[m]|1)|U))su.push_back(m);}assert(sx.size()==512&&su.size()==32);int r1=0,r2=0;for(M z:su){r1+=rk[z]==1;r2+=rk[z]==2;}assert(r1==3&&r2==28);
 vector<M> lifts,ss=su;bool in[65536]{};for(M m:ss)in[m]=1;for(M m:sx)if(!in[m]){lifts.push_back(m);int n=ss.size();for(int i=0;i<n;i++){M z=m^ss[i];ss.push_back(z);in[z]=1;}}assert(lifts.size()==4&&ss.size()==512);fill(nodes,nodes+5,0);complete=ns4=kept[0]=kept[1]=kept[2]=0;
 for(M b:su)if(rk[b]==2){vector<M> opts;for(M z:su)if(z<(z^b))opts.push_back(z);assert(opts.size()==16);State t{km[b],lm[b],1};vector<M> bas{b};rec(0,{0,b},t,lifts,opts,bas);}
 cout<<"ORBIT "<<tid<<" "<<oid<<" V "<<p.V<<" D "<<p.D<<" size "<<orb.size()<<" nodes";for(auto n:nodes)cout<<" "<<n;cout<<" complete "<<complete<<" ns4 "<<ns4<<" kept "<<kept[0]<<" "<<kept[1]<<" "<<kept[2]<<"\n";cout.flush();out.flush();oid++;
 }tid++;}}
