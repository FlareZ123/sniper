// Build beside mst_adjacent_certificate.cpp:
// g++ -O3 -std=c++17 mst_disjoint_certificate.cpp -lgmpxx -lgmp -o disjoint_cert
#define main adjacent_certificate_main
#include "mst_adjacent_certificate.cpp"
#undef main
Dy subup(Dy a,Dy b){if(!b.m)return a;if(cmp(a,b)<=0)return {};assert(a.e>=b.e);return norm(a.m-shift_round(b.m,a.e-b.e,false),a.e,true);}
Dy mx(Dy a,Dy b){return cmp(a,b)<0?b:a;}
vector<Dy> un, bn, env1, env3;
void init_birth(U K){
    un.resize(K+1);bn.resize(K+1);env1.resize(K+1);env3.resize(K+1);
    vector<Dy> vu(K+1); Dy fu=integer(1),fl=fu;
    for(U k=1;k<=K;k++){
        fu=mul(fu,integer(k),true);fl=mul(fl,integer(k),false);
        if(k<3)continue;
        Dy s{},v=integer(1);
        for(U j=1;j<=k;j++){v=mul(v,ratiod(k-j+1,k,true),true);if(j>=3)s=add(s,v,true);}
        un[k]=divi(s,integer(2*k*k),true);
        Dy ku=power(integer(k),k+1,true),kl=power(integer(k),k+1,false);
        vu[k]=mul(integer(k),divi(mul(un[k],ku,true),fl,true),true); // k u_k/k!
        Dy c{};for(U i=3;i<=k/2;i++){Dy v=mul(vu[i],vu[k-i],true);if(i!=k-i)v=mul(integer(2),v,true);c=add(c,v,true);}
        bn[k]=add(mul(integer(k*(k-3)/2),un[k],true),mul(divi(fu,mul(integer(2),kl,false),true),c,true),true);
    }
}
struct BirthBounds {Dy s1,s2,s3,delta; vector<Dy> J;};
// All bounds are simultaneously valid for a<=n<=b.
BirthBounds interval(U a,U b,bool delta){
    BirthBounds R{};R.J.resize(b+1);Dy one=integer(1);
    for(U k=1;k<=b;k++){
        U m=max(a,k);Dy v=one,vr=one,t=one,tr=one;
        if(k>=3){
            for(U i=0;i<k;i++){
                U dnum=k*(k+3)-2*i;U N=dnum>=2*k*i?m:b;
                U fnum=2*k*(N-i),fden=2*k*N-dnum;
                v=mul(v,ratiod(fnum,fden,true),true);
                if(delta)vr=mul(vr,ratiod((N+1-i)*fden,(N-i)*(fden+2*k),false),false);
            }
            U den=2*m-k-1;
            v=mul(v,ratiod(2,den,true),true);
            if(delta){vr=mul(vr,ratiod(den,den+2,false),false);R.delta=add(R.delta,mul(mul(un[k],v,true),subup(one,vr),true),true);}
            if(k>=4){
                Dy J=mul(bn[k],v,true);R.J[k]=J;
                U S2=k*(2*m-k-3);
                Dy mu1=ratiod(2*(k+1),S2+2*(k+1),true);
                Dy mu2=mul(mu1,ratiod(2*(k+2),S2+2*(k+2),true),true);
                R.s1=add(R.s1,divi(mul(J,mu1,true),integer(k),true),true);
                R.s2=add(R.s2,mul(J,mu2,true),true);
                R.s3=add(R.s3,divi(J,integer(k*k),true),true);
            }
        }
        if(delta){
            for(U i=0;i<k;i++){
                U dnum=k*(k+3)-2*(i+1); U N=dnum>=2*k*i?m:b;
                U fnum=2*k*(N-i),fden=2*k*N-dnum;
                t=mul(t,ratiod(fnum,fden,true),true);
                tr=mul(tr,ratiod((N+1-i)*fden,(N-i)*(fden+2*k),false),false);
            }
            R.delta=add(R.delta,divi(mul(t,subup(one,tr),true),integer(k*k*k),true),true);
        }
    }
    return R;
}
// a- and b-dependent prefix interval. All already-computed envelope entries
// remain rigorous, including any overlapping entries in current interval.
Dy merge_up(const BirthBounds& R,U a,U b){
    Dy r=R.s2;
    for(U k=4;k<=b;k++){
        U l=a>k?a-k:0,h=b-k;
        Dy x{},y{};
        for(U j=l;j<=h;j++){
            x=mx(x,j<a?env1[j]:R.s1);
            y=mx(y,j<a?env3[j]:R.s3);
        }
        r=add(r,mul(R.J[k],mul(integer(2),add(divi(x,integer(k),true),divi(y,integer(k*k),true),true),true),true),true);
    }
    return r;
}
int main(int argc,char**argv){
    U stop=argc>1?stoul(argv[1]):8191;
    assert(stop>=270 && stop<=8191);
    init_birth(stop);U a=4,count=0,maxratio=0;
    while(a<=stop){
        U width=a<30?0:(a<270?max(U(1),a/40):max(U(1),a/20));
        U b=min(stop,a+width);if(a<270)b=min(b,U(269));
        BirthBounds R;Dy M,D,ratio;
        for(;;){
            R=interval(a,b,a>=270);
            if(a<270)break;
            M=merge_up(R,a,b);D=mul(integer(b*b),add(R.delta,M,true),true);
            ratio=mul(D,ratiod(25,a-1,true),true);
            if(cmp(ratio,integer(1))<0)break;
            if(b==a){cerr<<"FAILED at "<<a<<", ratio="<<scaled(ratio,true)<<endl;return 1;}
            b=a+(b-a)/2;
        }
        for(U j=a;j<=b;j++){env1[j]=R.s1;env3[j]=R.s3;}
        if(a>=270){U r=scaled(ratio,true);maxratio=max(maxratio,r);count++;cout<<a<<","<<b<<","<<scaled(mul(integer(b*b),R.delta,true),true)<<","<<scaled(mul(integer(b*b),M,true),true)<<","<<r<<endl;}
        a=b+1;
    }
    cerr<<"PASS "<<count<<" intervals; max upper fraction of target = "<<maxratio<<" / 1e9"<<endl;return 0;
}
