// Exact rational rank certificate: modular rank lower bound plus integral kernel bases.
// g++ -O3 -std=c++17 opposite_two_swap_rank_certificate_agent32.cpp -o /tmp/opp
// /tmp/opp 31 90
#include <bits/stdc++.h>
using namespace std;
constexpr int P=1000003;
int inv(int a){int64_t b=1,x=a;int e=P-2;while(e){if(e&1)b=b*x%P;x=x*x%P;e>>=1;}return b;}
void add(vector<int>&v,int a,int b,int M,int sg){
    if(a>b)swap(a,b);if(a==b)return;
    // (1-x)^2 W_ab / x = x^(b-a)(1-x^a)(1-x^(M-b))(1+x^a+x^(a+1)).
    for(int u:{0,a,a+1})for(int v1:{0,a})for(int v2:{0,M-b}){
        int s=sg*(v1?-1:1)*(v2?-1:1);int idx=b-a+u+v1+v2;v[idx]+=s;
    }
}
vector<vector<int>> columns(int M,int i,int j){
    int R=2*M+3; vector<vector<int>> C(M,vector<int>(R));
    for(int k=1;k<M;k++)if(k!=i&&k!=j){add(C[k],k,i,M,1);add(C[k],k,j,M,-1);}
    return C;
}
int rankcols(const vector<vector<int>>&C,int i,int j){
    int M=C.size(),R=C[0].size();vector<vector<int>>bas(R);vector<int>v(R);int rank=0;
    for(int k=1;k<M;k++)if(k!=i&&k!=j){
        v=C[k];for(int &x:v){x%=P;if(x<0)x+=P;}
        for(int l=0;l<R;l++)if(v[l]){
            if(bas[l].empty()){int z=inv(v[l]);for(int t=l;t<R;t++)v[t]=(int64_t)v[t]*z%P;bas[l]=v;rank++;break;}
            int x=v[l];for(int t=l;t<R;t++){v[t]=(v[t]-(int64_t)x*bas[l][t])%P;if(v[t]<0)v[t]+=P;}
        }
    }return rank;
}
void check_vec(const vector<vector<int>>&C,int i,int j,const vector<int>&q){
    int M=C.size(),R=C[0].size();assert(q[0]==0&&q[i]==0&&q[j]==0);vector<int64_t>v(R);
    bool nz=false;for(int k=1;k<M;k++)if(q[k]){nz=true;for(int r=0;r<R;r++)v[r]+=(int64_t)q[k]*C[k][r];}
    assert(nz);for(auto a:v)assert(a==0);
}
int main(int argc,char**argv){
    assert(argc==3);int a=atoi(argv[1]),b=atoi(argv[2]);assert(3<=a&&a<=b);
    for(int d=2;d*d<=P;d++)assert(P%d);
    long long cnt=0,nb=0,ne=0,nz=0;
    for(int M=a;M<=b;M++){
        for(int i=1;i<M;i++)for(int j=i+1;j<M;j++){
            int h=M-j,g=gcd(gcd(i,j),M),pred=max(0,(i==h?g-2:(g-1)/2));
            auto C=columns(M,i,j);
            for(int r=1;r<=pred;r++){
                vector<int>E(g),q(M);E[r]=1;if(i!=h)E[g-1-r]=1;
                for(int k=1;k<M;k++)q[k]=E[k%g]-E[(k-1)%g];
                check_vec(C,i,j,q);nb++;
            }
            // In exceptional cases g=2, so the separated space is zero.
            if(h==i+2&&M%6==4&&i%6==4&&j%6==4){
                assert(pred==0&&g==2);vector<int>q(M);int e[6]={2,-3,2,0,-1,0};
                for(int k=1;k<M;k++)q[k]=e[(k-1)%6];check_vec(C,i,j,q);pred++;nb++;ne++;
            }
            int act=M-3-rankcols(C,i,j);
            if(act!=pred){cerr<<"MISMATCH "<<M<<' '<<i<<' '<<j<<' '<<pred<<' '<<act<<endl;return 1;}
            if(pred)nz++;cnt++;
        }
    }
    cout<<"PASS "<<cnt<<" matrices, "<<nb<<" independent integral basis vectors, "<<nz<<" nonzero kernels, "<<ne<<" exceptional lines; M="<<a<<".."<<b<<", prime modulus "<<P<<endl;
}
