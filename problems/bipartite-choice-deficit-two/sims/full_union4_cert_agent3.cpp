// Directed integer Bernstein certificate for four marked rows and U=2.
// Input: full_union4_domains_agent3.py. All acceptance decisions exact.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <iostream>
#include <map>
#include <numeric>
#include <unordered_map>
#include <vector>
#include <limits>
using namespace std;
using Z=__int128_t;
#ifndef NV
#define NV 10
#endif
constexpr int N=NV,D=5;using Key=uint64_t;
using P=map<Key,Z>;using C=int64_t;using Poly=vector<C>;using Polys=vector<Poly>;
constexpr C SCALE=C(1)<<42;
int expat(Key x,int i){return (x>>(3*i))&7;}
int binom(int n,int k){int a=1;for(int j=1;j<=k;j++)a=a*(n+1-j)/j;return a;}
P plusp(P a,const P& b,Z c=1){for(auto [k,v]:b)a[k]+=c*v;return a;}
P timesp(const P&a,const P&b){P p;for(auto [i,x]:a)for(auto [j,y]:b)if(x&&y)p[i+j]+=x*y;return p;}
P scale(P a,Z c){for(auto& [k,v]:a)v*=c;return a;}
P prod(initializer_list<P> p){P out{{0,1}};for(auto&q:p)out=timesp(out,q);return out;}
vector<Key> keys;unordered_map<Key,int> ids;vector<array<int,N>> exps;
void genkeys(int pos,int d,Key key){if(pos==N-1){key|=Key(d)<<(3*pos);ids[key]=keys.size();keys.push_back(key);array<int,N> a{};for(int i=0;i<N;i++)a[i]=expat(key,i);exps.push_back(a);return;}for(int e=0;e<=d;e++)genkeys(pos+1,d-e,key|(Key(e)<<(3*pos)));}
struct Move{int to,mult;};
struct Moves{vector<array<Move,6>> m;vector<uint8_t> sz;};
Moves moves[N][N];
void make_moves(){genkeys(0,D,0);for(int i=0;i<N;i++)for(int j=0;j<N;j++)if(i!=j){auto& m=moves[i][j];m.m.resize(keys.size());m.sz.resize(keys.size());for(int k=0;k<(int)keys.size();k++){int b=exps[k][j];m.sz[k]=b+1;for(int t=0;t<=b;t++){Key from=keys[k]+(Key(t)<<(3*i))-(Key(t)<<(3*j));m.m[k][t]={ids.at(from),binom(b,t)};}}}}
C floordiv(Z x,Z d){assert(d>0);Z q=x/d;if(x<0&&x%d)q--;assert(q>=numeric_limits<C>::min()&&q<=numeric_limits<C>::max());return (C)q;}
Poly dense(const P&p){Poly a(keys.size());for(auto [k,v]:p)if(v){int id=ids.at(k),m=1,z=D;for(int e:exps[id]){m*=binom(z,e);z-=e;}a[id]=floordiv(v*SCALE,m);assert(a[id]>-(C(1)<<55)&&a[id]<(C(1)<<55));}return a;}
Polys subdivide(const Polys&a,int i,int j){Polys b(a.size(),Poly(keys.size()));auto&m=moves[i][j];for(size_t p=0;p<a.size();p++)for(size_t k=0;k<keys.size();k++){int n=m.sz[k];if(n==1){b[p][k]=a[p][k];continue;}C z=0;for(int q=0;q<n;q++){auto t=m.m[k][q];z+=a[p][t.to]*t.mult;}const int d=1<<(n-1);b[p][k]=z>=0?z>>(n-1):-((-z+d-1)>>(n-1));}return b;}
// All polynomials below are 2058*H^5 times their indicated lower bounds.
struct Frozen{int row,M,zpos,zneg;vector<int> old;array<array<int,2>,3> corrections;};
struct Cert{
    uint64_t nodes=0,limit=8000000;int maxdepth=0,sl=-1,nbase=0;vector<Frozen> fr;
    using Verts=array<array<Z,13>,N>;
    static constexpr int SC=20;const Z S=Z(1)<<SC;
    struct Bounds{array<Z,4> al,ah,rl,rh,cl,ch;Z th;bool us[4]{},vs[4]{};};
    Bounds bounds(const Verts&v,int depth)const{
        Bounds b;b.al.fill(S);b.ah.fill(0);b.rl.fill(S);b.rh.fill(0);b.cl.fill(S);b.ch.fill(0);b.th=0;const Z den=Z(1)<<depth;
        for(auto&x:v){Z t=0;for(int i=0;i<4;i++){Z a=x[i],u=x[i+4],w=x[i+8],r=i==sl?x[12]:den-a-u-w,c=r+u+w;t+=a;b.al[i]=min(b.al[i],a*S/den);b.ah[i]=max(b.ah[i],(a*S+den-1)/den);b.rl[i]=min(b.rl[i],r*S/den);b.rh[i]=max(b.rh[i],(r*S+den-1)/den);b.cl[i]=min(b.cl[i],c*S/den);b.ch[i]=max(b.ch[i],(c*S+den-1)/den);b.us[i]|=u>0;b.vs[i]|=w>0;}b.th=max(b.th,(t*S+den-1)/den);}return b;
    }
    bool analytic(const Verts&v,int depth,const Bounds&b)const{
        const Z den=Z(1)<<depth;const auto&L=b.al;const auto&H=b.ah;
        for(int i=0;i<4;i++){
            if(3072*H[i]<=5*S ||1024*L[i]>=681*S)return true;
            bool good=true;for(Z a:{L[i],H[i]})for(Z c:{b.cl[i],b.ch[i]})if(5*c*S+1029*a*S-3072*a*c<0)good=false;if(good)return true;
        }
        if(count(b.us,b.us+4,true)<=1||count(b.vs,b.vs+4,true)<=1)return true;
        if(8*b.th<=5*S)return true;
        for(int col:{4,8}){array<Z,4> ratio{};for(auto&x:v)for(int j=0;j<4;j++)if(x[col+j]){if(!x[j])ratio[j]=S*10000;else ratio[j]=max(ratio[j],min(S*10000,(x[col+j]*S+x[j]-1)/x[j]));}Z z=accumulate(ratio.begin(),ratio.end(),Z(0))-*max_element(ratio.begin(),ratio.end());if(2048*z<=5*S)return true;}
        auto upper=[&](int omit)->Z{Z z=0;for(auto&x:v){Z q=0;for(int i=0;i<4;i++)if(i!=omit)q+=x[i];z=max(z,q);}return (z*S+den-1)/den;};
        array<Z,4> g;for(int i=0;i<4;i++)g[i]=b.ch[i]?min(100*S,L[i]*S/b.ch[i]):100*S;
        for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){
            if(!((b.us[i]&&b.us[j])||(b.vs[i]&&b.vs[j])))continue;
            int k=-1,l=-1;for(int h=0;h<4;h++)if(h!=i&&h!=j){if(k<0)k=h;else l=h;}
            Z G=S+g[i]+g[j];
            for(int h:{k,l}){int m=k+l-h;if(!((b.us[i]&&b.us[j]&&b.vs[m])||(b.vs[i]&&b.vs[j]&&b.us[m])))continue;if(343*G*(S+g[h])<1024*upper(m)*S)return false;}
            if((b.us[i]&&b.us[j]&&b.vs[k]&&b.vs[l])||(b.vs[i]&&b.vs[j]&&b.us[k]&&b.us[l]))if(343*G*(S+g[k]+g[l])<1024*b.th*S)return false;
        }
        return true;
    }
    bool rawsafe(int i,const Verts&v,int depth)const{
        const Z den=Z(1)<<depth;Z B=0;for(auto&x:v){Z t=0;for(int h=0;h<4;h++)if(h!=i)t+=x[h];B=max(B,t);}if(1024*B<=343*den)return true;
        Z z=S;for(int h=0;h<4;h++)if(h!=i){Z ratio=4*S;bool any=false;for(auto&x:v){Z r=h==sl?x[12]:den-x[h]-x[h+4]-x[h+8];if(r>0){any=true;ratio=min(ratio,x[h]*S/r);}}if(!any)return true;z+=ratio;}return 343*z*den>=1024*B*S;
    }
    bool check(const Polys&a,const Verts&v,int depth=0){
        nodes++;maxdepth=max(maxdepth,depth);auto b=bounds(v,depth);if(analytic(v,depth,b))return true;
        if(nodes>limit||depth>90){cerr<<"limit "<<nodes<<" depth "<<depth<<"\n";return false;}
        int K=keys.size();
        Poly base=a[0];for(int p=1;p<nbase;p++)for(int k=0;k<K;k++)if(a[p][k]<0)base[k]+=a[p][k];
        // Whole lower-polynomial selection, never coefficientwise maxima.
        vector<vector<const Poly*>> cand;vector<int> sel;vector<Poly> newcand(fr.size());int fi=0;
        for(auto&f:fr){vector<const Poly*> c;for(int z:f.old)c.push_back(&a[z]);
            Poly &m=newcand[fi++];m=a[f.M];int hidx=0;
            for(int h=0;h<4;h++)if(h!=f.row){int j=-1,k=-1;for(int q=0;q<4;q++)if(q!=f.row&&q!=h){if(j<0)j=q;else k=q;}
                int pick=(b.rl[j]+b.rh[j]<=b.rl[k]+b.rh[k])?0:1;auto&p=a[f.corrections[hidx++][pick]];for(int q=0;q<K;q++)if(p[q]<0)m[q]+=p[q];
            }
            if(!rawsafe(f.row,v,depth)){
                Z den=Z(1)<<depth,B=0;for(auto&x:v){Z z=0;for(int h=0;h<4;h++)if(h!=f.row)z+=x[h];B=max(B,z);}
                Z Q=max(Z(0),1024*((B*S+den-1)/den)-343*S);
                for(int q=0;q<K;q++){C z=a[f.zpos][q]+floordiv(Q*a[f.zneg][q],343*S);if(z<0)m[q]+=z;}
            }
            c.push_back(&m);
            int pick=0;double best=-numeric_limits<double>::infinity();for(int j=0;j<(int)c.size();j++){double s=0;for(C x:*c[j])s+=(double)x;if(s>best){best=s;pick=j;}}
            sel.push_back(pick);for(int k=0;k<K;k++)base[k]+=(*c[pick])[k];cand.push_back(move(c));
        }
        auto score=[&](const Poly&p)->double{double z=0;for(C x:p)if(x<0)z+=(double)(-x);return z;};
        double best=score(base);if(best==0)return true;
        for(int sweep=0;sweep<2;sweep++){bool changed=false;for(int g=0;g<(int)cand.size();g++){int old=sel[g],pick=old;const auto& O=*cand[g][old];for(int j=0;j<(int)cand[g].size();j++)if(j!=old){const auto& J=*cand[g][j];double z=0;for(int k=0;k<K;k++){C x=base[k]-O[k]+J[k];if(x<0)z+=(double)(-x);if(z>best)break;}if(z<best){best=z;pick=j;}}if(pick!=old){const auto& J=*cand[g][pick];for(int k=0;k<K;k++)base[k]+=J[k]-O[k];sel[g]=pick;changed=true;}if(best==0&&all_of(base.begin(),base.end(),[](C x){return x>=0;}))return true;}if(!changed)break;}
        long double scores[N][N]{};bool neg=false;
        for(int k=0;k<K;k++)if(base[k]<0){neg=true;long double z=(long double)(-base[k]);int supp=0,q0=-1;for(int i=0;i<N;i++)if(exps[k][i]){supp++;q0=i;}if(supp==1){for(int j=0;j<N;j++)if(j!=q0)scores[min(q0,j)][max(q0,j)]+=z;continue;}for(int i=0;i<N;i++)if(exps[k][i])for(int j=i+1;j<N;j++)if(exps[k][j])scores[i][j]+=z*exps[k][i]*exps[k][j];}
        if(!neg)return true;
        int i=-1,j=-1;long double bs=-1;for(int p=0;p<N;p++)for(int q=p+1;q<N;q++){long double len=0;for(int k=0;k<13;k++){long double dx=(long double)(v[p][k]-v[q][k]);len+=dx*dx;}long double val=(depth%4==3?1:scores[p][q])*len;if(val>bs){bs=val;i=p;j=q;}}
        if(i<0||j<0||bs<=0){cerr<<"no split\n";return false;}
        Verts l=v,r=v;for(int h=0;h<N;h++)for(int k=0;k<13;k++){l[h][k]*=2;r[h][k]*=2;}for(int k=0;k<13;k++)l[j][k]=r[i][k]=v[i][k]+v[j][k];
        if(analytic(l,depth+1,bounds(l,depth+1))){nodes++;maxdepth=max(maxdepth,depth+1);}else{Polys p=subdivide(a,i,j);if(!check(p,l,depth+1))return false;}
        if(analytic(r,depth+1,bounds(r,depth+1))){nodes++;maxdepth=max(maxdepth,depth+1);return true;}Polys p=subdivide(a,j,i);return check(p,r,depth+1);
    }
};
bool nonzero(const P&p){return any_of(p.begin(),p.end(),[](auto x){return x.second!=0;});}
int main(int argc,char**argv){make_moves();int count,n;if(!(cin>>count>>n)||n!=N)return 3;int start=argc>1?atoi(argv[1]):0,end=argc>2?atoi(argv[2]):count;uint64_t total=0;int depth=0,done=0;
    for(int cc=0;cc<count;cc++){int id,typ,sl;cin>>id>>typ>>sl;if(!cin||id!=cc||sl<-1||sl>=4)return 3;Cert::Verts vert{};array<P,4>a,u,v,R;P H,T;
        for(int i=0;i<N;i++){int row[13];for(auto&x:row)cin>>x;if(!cin)return 3;Key key=Key(1)<<(3*i);H[key]=1;int as=0,us=0,vs=0;for(int j=0;j<4;j++){if(row[j]<0||row[j+4]<0||row[j+8]<0||row[j]+row[j+4]+row[j+8]+(j==sl?row[12]:0)>1)return 3;as+=row[j];us+=row[j+4];vs+=row[j+8];a[j][key]=row[j];u[j][key]=row[j+4];v[j][key]=row[j+8];R[j][key]=j==sl?row[12]:1-row[j]-row[j+4]-row[j+8];}if(as>1||us!=1||vs>1||(sl>=0&&as!=1)||row[12]<0||(sl<0&&row[12]))return 3;T[key]=as;for(int j=0;j<13;j++)vert[i][j]=row[j];}
        if(cc<start||cc>=end)continue;
        Cert cert;cert.sl=sl;auto b=cert.bounds(vert,0);if(cert.analytic(vert,0,b)){cout<<id<<" "<<typ<<" "<<sl<<" 1 1 0\n";total++;done++;continue;}
        P pos;vector<P> neg;
        for(int i=0;i<4;i++)for(int j=i+1;j<4;j++){int k=-1,l=-1;for(int z=0;z<4;z++)if(z!=i&&z!=j){if(k<0)k=z;else l=z;}auto C=plusp(timesp(u[i],v[j]),timesp(v[i],u[j]));auto br=plusp(plusp(timesp(a[k],a[l]),timesp(a[k],R[l])),timesp(a[l],R[k]));pos=plusp(pos,scale(prod({C,br,H}),2058));P co=plusp(scale(H,343),plusp(a[k],a[l]),-1024);neg.push_back(scale(prod({co,C,R[k],R[l]}),6));pos=plusp(pos,scale(prod({plusp(scale(H,343),T,-1024),u[i],u[j],v[k],v[l]}),6));}
        for(int m=0;m<4;m++){P rr,uu{{0,1}},vv{{0,1}};for(int h=0;h<4;h++)if(h!=m){uu=timesp(uu,u[h]);vv=timesp(vv,v[h]);int i=-1,j=-1;for(int z=0;z<4;z++)if(z!=m&&z!=h){if(i<0)i=z;else j=z;}P C=plusp(prod({u[i],u[j],v[m]}),prod({v[i],v[j],u[m]}));rr=plusp(rr,timesp(C,R[h]));pos=plusp(pos,scale(prod({C,a[h],H}),2058));}P co=plusp(scale(H,343),plusp(T,a[m],-1),-1024);neg.push_back(scale(timesp(co,rr),6));pos=plusp(pos,scale(timesp(co,plusp(timesp(uu,v[m]),timesp(vv,u[m]))),6));}
        Polys polys{dense(pos)};for(auto&q:neg){auto x=dense(q);if(any_of(x.begin(),x.end(),[](int64_t x){return x<0;}))polys.push_back(move(x));}cert.nbase=polys.size();
        for(int i=0;i<4;i++){P di=timesp(u[i],v[i]);if(!nonzero(di))continue;Frozen f;f.row=i;P A{{0,1}};for(int j=0;j<4;j++)if(j!=i)A=timesp(A,a[j]);P M=A;for(int h=0;h<4;h++)if(h!=i){int j=-1,k=-1;for(int z=0;z<4;z++)if(z!=i&&z!=h){if(j<0)j=z;else k=z;}M=plusp(M,prod({R[h],a[j],a[k]}));}f.old.push_back(polys.size());polys.push_back(dense(scale(timesp(di,M),10)));f.M=polys.size();polys.push_back(dense(scale(timesp(di,M),2058)));P Zp,Zn{{0,1}};for(int h=0;h<4;h++)if(h!=i){int j=-1,k=-1;for(int z=0;z<4;z++)if(z!=i&&z!=h){if(j<0)j=z;else k=z;}Zp=plusp(Zp,prod({a[h],R[j],R[k]}));Zn=timesp(Zn,R[h]);}f.zpos=polys.size();polys.push_back(dense(scale(timesp(di,Zp),2058)));f.zneg=polys.size();polys.push_back(dense(scale(timesp(di,Zn),-2058)));int idx=0;
            for(int h=0;h<4;h++)if(h!=i){int j=-1,k=-1;for(int z=0;z<4;z++)if(z!=i&&z!=h){if(j<0)j=z;else k=z;}P D0=plusp(A,timesp(a[h],plusp(plusp(timesp(a[j],R[k]),timesp(a[k],R[j])),timesp(plusp(a[j],a[k]),R[h]),-1)));P C=plusp(scale(timesp(a[h],plusp(H,plusp(a[j],a[k]),-1)),2058),timesp(plusp(scale(H,1029),a[h],-6144),R[h]));int ix=0;
                for(int l:{j,k}){P DD=plusp(scale(D0,2058),prod({a[h],R[h],R[l]}),-6144);Poly cand=dense(timesp(di,DD));bool dominated=false;for(int z:f.old){bool ge=true;for(size_t m=0;m<cand.size();m++)if(cand[m]>polys[z][m]){ge=false;break;}if(ge){dominated=true;break;}}if(!dominated){f.old.push_back(polys.size());polys.push_back(move(cand));}f.corrections[idx][ix++]=polys.size();polys.push_back(dense(prod({di,C,R[l]})));}idx++;
            }cert.fr.push_back(move(f));
        }
        bool ok=cert.check(polys,vert);cout<<id<<" "<<typ<<" "<<sl<<" "<<ok<<" "<<cert.nodes<<" "<<cert.maxdepth<<endl;if(!ok)return 1;total+=cert.nodes;depth=max(depth,cert.maxdepth);done++;
    }cerr<<"PASS cases="<<done<<" nodes="<<total<<" depth="<<depth<<"\n";
}
