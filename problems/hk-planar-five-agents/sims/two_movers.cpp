
#include <bits/stdc++.h>
#include <boost/multiprecision/cpp_int.hpp>
using namespace std;
using i128=__int128_t;
using I256=boost::multiprecision::int256_t;
using ll=long long;
struct Mat { ll a[2][2]; };
Mat mul(Mat a,Mat b){Mat c{};for(int i=0;i<2;i++)for(int j=0;j<2;j++)for(int k=0;k<2;k++)c.a[i][j]+=a.a[i][k]*b.a[k][j];return c;}
Mat add(Mat a,Mat b){for(int i=0;i<2;i++)for(int j=0;j<2;j++)a.a[i][j]+=b.a[i][j];return a;}
Mat smul(Mat a,ll k){for(int i=0;i<2;i++)for(int j=0;j<2;j++)a.a[i][j]*=k;return a;}
struct Pair{int masks[2];ll d;Mat M,C;int orbit;};
vector<Pair> ps;
int mapidx[16][16],trans[6][256];
int pperms[6][3]={{0,1,2},{0,2,1},{1,0,2},{1,2,0},{2,0,1},{2,1,0}};
int pmask(int m,int p){int r=m&8;for(int k=0;k<3;k++)if(m&(1<<k))r|=1<<pperms[p][k];return r;}
void init(){
    memset(mapidx,-1,sizeof mapidx);
    for(int a=0;a<16;a++)for(int b=0;b<16;b++){
        if((a&8)&&!(b&8))continue;
        Pair x{};x.masks[0]=a;x.masks[1]=b;
        int n[2]={1+__builtin_popcount((unsigned)a),1+__builtin_popcount((unsigned)b)};
        x.d=lcm(n[0],n[1]);
        for(int i=0;i<2;i++){int m=x.masks[i];ll z=x.d/n[i];x.M.a[i][i]=z;x.M.a[i][1-i]=(m&8)?z:0;x.C.a[i][0]=(m&2)?z:0;x.C.a[i][1]=(m&4)?z:0;}
        mapidx[a][b]=ps.size();ps.push_back(x);
    }
    for(int i=0;i<(int)ps.size();i++){int mn=i;for(int p=0;p<6;p++){int j=mapidx[pmask(ps[i].masks[0],p)][pmask(ps[i].masks[1],p)];trans[p][i]=j;mn=min(mn,j);}ps[i].orbit=mn;}
}
struct Vec{ll x,y;int g;};
i128 det(Vec a,Vec b){return (i128)a.x*b.y-(i128)a.y*b.x;}
i128 ab(i128 x){return x<0?-x:x;}
I256 cv(i128 x){return I256(x);}
struct Bounds{
    i128 ln=1,ld=1,hn=0,hd=0;
    bool lt(i128 a,i128 b,i128 c,i128 d){ // a/b < c/d, den positive
        // cross products may exceed 128; use int256
        return cv(a)*cv(d)<cv(c)*cv(b);
    }
    bool add(i128 p,i128 q){
        // p+q*r>0, r>=1
        if(q==0)return p>0;
        if(q>0){
            if(p>=0)return true;
            if(lt(ln,ld,-p,q)){ln=-p;ld=q;}
        }else{
            if(p<=0)return false;
            q=-q;
            if(!hd||lt(p,q,hn,hd)){hn=p;hd=q;}
        }
        return !hd||lt(ln,ld,hn,hd);
    }
};
string is(i128 x){if(!x)return "0";bool neg=x<0;if(neg)x=-x;string s;while(x){s.push_back('0'+x%10);x/=10;}if(neg)s+='-';reverse(s.begin(),s.end());return s;}
long long total=0,singular=0,stationary=0,rejected=0,feasible=0;
bool canon(const vector<int>&w){
    int q=w.size(),a=w[0];
    for(int k=0;k<q;k++){
        if(ps[w[k]].orbit!=a)continue;
        for(int p=0;p<6;p++){
            if(trans[p][w[k]]!=a)continue;
            for(int j=1;j<q;j++){
                int x=trans[p][w[(k+j)%q]];
                if(x<w[j])return false;
                if(x>w[j])break;
            }
        }
    }
    return true;
}
bool test(const vector<int>&w,bool output=true){
    total++;
    int q=w.size();
    Mat M{{{1,0},{0,1}}},C{};ll D=1;
    for(int j:w){const auto&p=ps[j];C=add(mul(p.M,C),smul(p.C,D));M=mul(p.M,M);D*=p.d;}
    ll a=D-M.a[0][0],b=-M.a[0][1],c=-M.a[1][0],d=D-M.a[1][1];
    i128 DD=(i128)a*d-(i128)b*c;
    if(!DD){singular++;return false;}
    if(DD<0||DD>LLONG_MAX){cerr<<"bad denominator "<<is(DD)<<"\n";exit(2);}
    ll den=(ll)DD;
    Mat X{};
    for(int j=0;j<2;j++){
        i128 z0=(i128)d*C.a[0][j]-(i128)b*C.a[1][j],z1=-(i128)c*C.a[0][j]+(i128)a*C.a[1][j];
        if(z0<0||z0>den||z1<0||z1>den){cerr<<"bad position\n";exit(2);}
        X.a[0][j]=(ll)z0;X.a[1][j]=(ll)z1;
    }
    // common denominator is invariant for all cyclic shifts of the product.
    Mat X0=X;
    bool moved[2]={false,false};
    vector<Vec> V,U;
    V.reserve(8*q);U.reserve(8*q);
    for(int j:w){
        const auto&p=ps[j];
        for(int i=0;i<2;i++){
            if(X.a[i][0]!=X0.a[i][0]||X.a[i][1]!=X0.a[i][1])moved[i]=true;
            for(int k=0;k<4;k++){
                Vec z{-X.a[i][0],-X.a[i][1],i};
                if(k==1)z.x+=den;
                else if(k==2)z.y+=den;
                else if(k==3){z.x+=X.a[1-i][0];z.y+=X.a[1-i][1];}
                if(p.masks[i]&(1<<k)){if(z.x||z.y)V.push_back(z);}
                else {if(!z.x&&!z.y){rejected++;return false;}U.push_back(z);}
            }
        }
        Mat Y{};
        for(int i=0;i<2;i++)for(int k=0;k<2;k++){
            i128 num=(i128)p.M.a[i][0]*X.a[0][k]+(i128)p.M.a[i][1]*X.a[1][k]+(i128)p.C.a[i][k]*den;
            if(num%p.d){cerr<<"nonintegral cyclic numerator\n";exit(2);}
            Y.a[i][k]=(ll)(num/p.d);
        }
        X=Y;
    }
    if(memcmp(&X,&X0,sizeof X)){cerr<<"not closed\n";exit(2);}
    if(!moved[0]||!moved[1]){stationary++;return false;}
    // Deduplicate vectors up to sign and radius group.
    auto dedup=[](vector<Vec>&v){
        for(auto&z:v)if(z.x<0||(z.x==0&&z.y<0)){z.x=-z.x;z.y=-z.y;}
        sort(v.begin(),v.end(),[](Vec a,Vec b){return tie(a.g,a.x,a.y)<tie(b.g,b.x,b.y);});
        v.erase(unique(v.begin(),v.end(),[](Vec a,Vec b){return a.g==b.g&&a.x==b.x&&a.y==b.y;}),v.end());
    };
    dedup(V);dedup(U);
    Bounds B;
    // Check single collinear representations first.
    for(const Vec&u:U)for(const Vec&v:V){
        if(det(u,v))continue;
        i128 D=ab(v.x?v.x:v.y),A=ab(v.x?u.x:u.y);
        i128 p=(v.g==0?A:0)-(u.g==0?D:0),q=(v.g==1?A:0)-(u.g==1?D:0);
        if(!B.add(p,q)){rejected++;return false;}
    }
    // Two-vector representations give all edges of minimal symmetric convex ball.
    for(int i=0;i<(int)V.size();i++)for(int j=i+1;j<(int)V.size();j++){
        const Vec&v=V[i];const Vec&z=V[j];i128 D=ab(det(v,z));if(!D)continue;
        for(const Vec&u:U){
            i128 A=ab(det(u,z)),C=ab(det(v,u));
            i128 p=(v.g==0?A:0)+(z.g==0?C:0)-(u.g==0?D:0);
            i128 q=(v.g==1?A:0)+(z.g==1?C:0)-(u.g==1?D:0);
            if(!B.add(p,q)){rejected++;return false;}
        }
    }
    feasible++;
    if(output){cout<<"FOUND q="<<q<<" schedule=";for(int j:w)cout<<"("<<ps[j].masks[0]<<","<<ps[j].masks[1]<<")";cout<<" ratio "<<is(B.ln)<<"/"<<is(B.ld)<<" < r < "<<is(B.hn)<<"/"<<is(B.hd)<<" den="<<den<<endl;}
    return true;
}
bool rec(vector<int>&w,const vector<int>&opts,int k,bool stop){
    if(k==(int)w.size()){if(!canon(w))return false;return test(w)&&stop;}
    for(int j:opts){w[k]=j;if(rec(w,opts,k+1,stop))return true;}
    return false;
}
int main(int argc,char**argv){
    init();int q=argc>1?atoi(argv[1]):3;int begin=argc>2?atoi(argv[2]):0,end=argc>3?atoi(argv[3]):(int)ps.size();bool stop=argc>4?atoi(argv[4]):true;
    vector<int>w(q);
    auto st=chrono::steady_clock::now();
    if(begin<0){long long N=end;mt19937_64 rng(20261205+q);for(long long k=0;k<N;k++){for(int&i:w)i=rng()%ps.size();if(test(w)&&stop)break;}}
    else for(int i=begin;i<end;i++){
        if(ps[i].orbit!=i)continue;
        vector<int> opts;for(int j=0;j<(int)ps.size();j++)if(ps[j].orbit>=i)opts.push_back(j);
        w[0]=i;
        if(rec(w,opts,1,stop))break;
    }
    cout<<"TOTAL "<<total<<" singular "<<singular<<" stationary "<<stationary<<" reject "<<rejected<<" feasible "<<feasible<<" seconds "<<chrono::duration<double>(chrono::steady_clock::now()-st).count()<<endl;
}
