
#include <array>
#include <vector>
#include <iostream>
#include <cstdint>
#include <cassert>
#include <algorithm>
using namespace std;
using P=array<int,2>;
using V=array<int,4>; // coordinates s,p,t,q
using Q=array<int,3>; // symmetric 2x2: 00,01,11
using C=array<int,4>; // binary cubic: 000,001,011,111
int m(int x){x%=5;return x<0?x+5:x;}
int dot(Q H,P y,P z){return m(H[0]*y[0]*z[0]+H[1]*(y[0]*z[1]+y[1]*z[0])+H[2]*y[1]*z[1]);}
P times(Q H,P x){return {m(H[0]*x[0]+H[1]*x[1]),m(H[1]*x[0]+H[2]*x[1])};}
bool zero(Q H){return H==Q{0,0,0};}
bool zero(P x){return x==P{0,0};}
bool zero(V x){return x==V{0,0,0,0};}
int det(Q H){return m(H[0]*H[2]-H[1]*H[1]);}
P first(V x){return {x[0],x[1]};}
P second(V x){return {x[2],x[3]};}
V join(P x,P y){return {x[0],x[1],y[0],y[1]};}
bool prop(V x,V y){for(int i=0;i<4;i++)for(int j=i+1;j<4;j++)if(m(x[i]*y[j]-x[j]*y[i]))return false;return true;}
const V s{1,0,0,0},p{0,1,0,0},t{0,0,1,0},q{0,0,0,1};
vector<P> allP;

struct Local {
    Q S,D,H;
    vector<P> ker, other;
    bool radical;
    // radical means this block permits a zero contraction when
    // the local mean coefficient is 1 and the other mean is -1.
};
vector<Local> records(int vs,int vp,int vt){
    vector<Local> out;
    for(int A=0;A<5;A++)for(int B=0;B<5;B++)
    for(int C=0;C<5;C++)for(int D=0;D<5;D++){
        Local L;
        L.S={A,B,C}; L.D={B,C,D};
        if(zero(L.D))continue; // injectivity at the difference
        L.H={m(vs*A+vp*B+vt),m(vs*B+vp*C),m(vs*C+vp*D)};
        if(det(L.H))continue;
        L.radical=false;
        for(int k=0;k<5;k++)if(Q{m(A+k*B-1),m(B+k*C),m(C+k*D)}==Q{0,0,0})L.radical=true;
        for(P z:allP){
            if(zero(times(L.H,z)))L.ker.push_back(z);
            if(m(L.H[1]*z[0]+L.H[2]*z[1])==0 && dot(L.H,z,z)==m(L.H[0]-L.H[2]))L.other.push_back(z);
        }
        if(!L.other.empty())out.push_back(L);
    }
    return out;
}
struct Form{
    const Local &L,&R;
    int S(V y,V z)const{
        return m(dot(L.S,first(y),first(z))+y[0]*z[2]+y[2]*z[0]+y[2]*z[2]);
    }
    int U(V y,V z)const{
        return m(dot(R.S,second(y),second(z))+y[0]*z[0]+y[0]*z[2]+y[2]*z[0]);
    }
    int D(V y,V z)const{return dot(L.D,first(y),first(z));}
    int E(V y,V z)const{return dot(R.D,second(y),second(z));}
    int T(V x,V y,V z)const{return m(x[0]*S(y,z)+x[1]*D(y,z)+x[2]*U(y,z)+x[3]*E(y,z));}
    // T(w,y,-), or any pair contraction as a row
    V cov(V y,V z)const{return {S(y,z),D(y,z),U(y,z),E(y,z)};}
};
int LC(V y){return m(y[0]+y[2]);}
using Row=array<int,5>;
struct Sys{
    array<Row,4> piv{};
    bool good=true;
    void add(V r,int rhs){
        if(!good)return;
        Row a{r[0],r[1],r[2],r[3],m(rhs)};
        for(int i=0;i<4;i++)if(a[i]){
            if(piv[i][i]){
                int k=a[i];
                for(int j=i;j<5;j++)a[j]=m(a[j]-k*piv[i][j]);
            }else{
                int k=1;while(m(k*a[i])!=1)k++;
                for(int j=i;j<5;j++)a[j]=m(k*a[j]);
                piv[i]=a;return;
            }
        }
        if(a[4])good=false;
    }

};
struct Counts{
    uint64_t forms=0,formrank=0,w=0,as=0,bs=0,ab=0,linear=0;
    void print()const{
        cout<<forms<<" "<<formrank<<" "<<w<<" "<<as<<" "<<bs<<" "<<ab<<" "<<linear<<"\n";
    }
};
int main(){
    for(int a=0;a<5;a++)for(int b=0;b<5;b++)allP.push_back({a,b});
    Counts total;
    // v satisfies LC(v)=0. This exhausts v in F5^4.
    for(int h=0;h<5;h++)for(int j=0;j<5;j++)for(int k=0;k<5;k++){
        V v{h,j,m(-h),k};if(zero(v))continue;
        auto ls=records(h,j,m(-h)),rs=records(m(-h),k,h);
        for(const Local& L:ls)for(const Local& R:rs){
            total.forms++;
            if(zero(L.H)&&zero(R.H))continue;
            if(L.radical&&R.radical)continue; // a common nonzero radical
            total.formrank++;
            Form F{L,R};
            for(P wl:L.ker)for(P wr:R.ker){
                V w=join(wl,wr);
                if(zero(w)||prop(v,w))continue;
                total.w++;
                int dw=dot(L.D,wl,wl),ew=dot(R.D,wr,wr);
                vector<V> aa,bb;
                for(P al:L.ker)if(dot(L.D,al,al)==dw)
                    for(P ar:R.other){
                        if(dot(R.D,ar,wr))continue;
                        V a=join(al,ar);
                        if(F.S(a,w)!=0 || F.U(a,w)!=1)continue;
                        aa.push_back(a);
                    }
                if(aa.empty())continue;
                total.as+=aa.size();
                for(P br:R.ker)if(dot(R.D,br,br)==ew)
                    for(P bl:L.other){
                        if(dot(L.D,bl,wl))continue;
                        V b=join(bl,br);
                        if(F.S(b,w)!=1 || F.U(b,w)!=0)continue;
                        bb.push_back(b);
                    }
                if(bb.empty())continue;
                total.bs+=bb.size();
                for(V a:aa)for(V b:bb){
                    if(prop(a,b))continue;
                    if(F.D(a,b)||F.E(a,b))continue;
                    if(F.T(a,a,b)!=1 || F.T(a,b,b)!=1)continue;
                    total.ab++;
                    Sys e;
                    e.add(F.cov(a,s),1);
                    e.add(F.cov(a,t),0);
                    e.add(F.cov(b,s),0);
                    e.add(F.cov(b,t),1);
                    e.add(F.cov(a,p),0);
                    e.add(F.cov(b,q),0);
                    e.add(F.cov(w,p),0);
                    e.add(F.cov(w,q),0);
                    e.add(F.cov(a,b),1-LC(w));
                    e.add({1,0,1,0},1-F.T(a,b,w));
                    e.add(F.cov(w,a),1-LC(b));
                    e.add(F.cov(w,b),1-LC(a));
                    e.add(F.cov(w,s),1-F.T(a,b,t));
                    e.add(F.cov(w,t),1-F.T(a,b,s));
                    e.add(F.cov(w,w),1);
                    if(!e.good)continue;
                    total.linear++;
                    cerr<<"A necessary system is consistent; this certificate has not excluded the branch.\n";
                    return 1;
                }
            }
        }
    }
    cout<<"forms formrank w as bs ab linear\n";
    total.print();
    assert(total.linear==0);
}
