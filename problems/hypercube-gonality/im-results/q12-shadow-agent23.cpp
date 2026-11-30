// Q12 two-sided shifted shadows and joint cheap-witness dual certificate.
// Compile beside shift-link-agent23.cpp (the earlier exact certificate).
#define main shift_link_original_main
#include "shift-link-agent23.cpp"
#undef main
#include <map>
#include <numeric>

namespace newq12 {
vector<int> active_up[MAXN+1][MAXN+1][MAXN+1];
map<array<int,4>,Face> two;
bool use_two=false,invalid=false;
int maxq[MAXN+1][MAXN+1],maxl[MAXN+1][MAXN+1];
vector<Face> pending;
I all=0,active_fit=0,two_fit=0,two_fail=0,final_fail=0;

// A(j,z): lower bound on grade z of N_j[F] in Q_(n-1).
int active_A(const Face&f,int j,int z){
    int a=f[1],res=0;
    if(z<0||z>m)return 0;
    for(int e=0;e<=min({m-a,z,j});e++){
        int zz=z-e,h=j-e,i=zz-h;
        if(zz>a)continue;
        int v=i<=0?bin(a,zz):active_up[a][h][i][f[i]];
        if(use_two&&i>=2&&f[i]>0){
            auto it=two.find({a,i,f[i],f[i-1]});
            if(it==two.end()){invalid=true;return 0;}
            v=max(v,it->second[zz]);
        }
        res+=bin(m-a,e)*v;
    }
    return res;
}
Face active_L(const Face& f,int k){
    Face out{};for(int z=0;z<=n;z++)out[z]=active_A(f,k+1,z)+active_A(f,k,z-1);return out;
}
bool shell_closes(const Face&f,int r){
    for(int k=1;k<n;k++){
        if(M[k]*r>I(N)*scale)break;
        if(I(excess(active_L(f,k)))*scale>=M[k]*r||invalid)return true;
    }
    return false;
}
void first(const Face&f,int r){
    ++all;Face l0=active_L(f,0);assert(accumulate(l0.begin(),l0.end(),0)>=4*r);if(excess(l0)>0)return;++active_fit;
    if(shell_closes(f,r))return;
    pending.push_back(f);int a=f[1];
    for(int i=2;i<=linkH;i++)if(f[i]){
        maxq[a][i]=max(maxq[a][i],f[i]);maxl[a][i]=max(maxl[a][i],f[i-1]);
    }
}
void enumerate_new(Face& f,int i,int r){
    if(i>linkH||f[i-1]==0){for(int j=i;j<=linkH;j++)f[j]=0;first(f,r);return;}
    int upper=min({bin(m,i),hi(i,f[i-1],m),cap[n]/2-r});
    if(i>=2)upper=min(upper,bin(f[1],i));
    for(int z=0;z<=upper;z++){
        f[i]=z;bool ok=true;int p=1;
        for(int j=1;j<=i+1;j++){p+=up[1][j-1][f[j-1]]+f[j-1];if(p>cap[j]){ok=false;break;}}
        if(ok)enumerate_new(f,i+1,r+z);
    }
}

// Enumerate every shifted uniform family of bounded size, using decreasing
// bitmask order. All immediate right-shift predecessors must be present.
struct Uniform {
    int a,k,Q,K,depth=0,D=0;I states=0;
    vector<int> v,down,above;vector<char> in;
    vector<vector<int>> pred,sub,sup;Face U{};
    vector<vector<Face>> tab;
    Uniform(int aa,int kk,int q,int l):a(aa),k(kk),Q(q),K(l),down(1<<a),above(1<<a),in(1<<a),tab(Q+1,vector<Face>(K+1)){
        for(auto& x:tab)for(auto& y:x)y.fill(INF);
        for(int x=(1<<a)-1;x>=0;x--)if(__builtin_popcount(unsigned(x))==k)v.push_back(x);
        for(int x:v){
            vector<int> p,l,u;
            for(int j=0;j<a;j++)if(x>>j&1){l.push_back(x^(1<<j));if(j+1<a&&!(x>>(j+1)&1))p.push_back(x^(3<<j));}
            int rest=((1<<a)-1)^x;for(int y=rest;;y=(y-1)&rest){u.push_back(x|y);if(y==0)break;}
            pred.push_back(p);sub.push_back(l);sup.push_back(u);
        }
    }
    void dfs(int last){
        ++states;if(D>K)return;
        for(int j=k;j<=a;j++)tab[depth][D][j]=min(tab[depth][D][j],U[j]);
        if(depth==Q)return;
        for(int i=last+1;i<int(v.size());i++){
            bool ok=true;for(int p:pred[i])if(!in[p]){ok=false;break;}if(!ok)continue;
            int x=v[i];in[x]=true;++depth;
            for(int p:sub[i])if(down[p]++==0)++D;
            for(int p:sup[i])if(above[p]++==0)++U[__builtin_popcount(unsigned(p))];
            dfs(i);
            for(int p:sup[i])if(--above[p]==0)--U[__builtin_popcount(unsigned(p))];
            for(int p:sub[i])if(--down[p]==0)--D;
            --depth;in[x]=false;
        }
    }
    void run(){
        dfs(-1);cout<<"uniform "<<a<<' '<<k<<' '<<Q<<' '<<K<<" states="<<states<<'\n';
        for(int q=0;q<=Q;q++)for(int l=0;l<=K;l++){
            if(l)for(int j=k;j<=a;j++)tab[q][l][j]=min(tab[q][l][j],tab[q][l-1][j]);
            if(tab[q][l][k]!=INF)two[{a,k,q,l}]=tab[q][l];
        }
    }
};

// Exact rational Lagrange upper bound on the overlap with a cheap witness.
// Maximize benefit - lambda*cut - mu*size on a relaxation with KK.
int joint(const Face& l,const Face& l0,int lambda,int mu,int den){
    const int NEG=-1000000000;
    vector<int> pre(n+1,NEG);
    pre[n]=den*(min(l[0],1)+min(l[1],n))-lambda*(n+n*(n-2))-mu*(n+1);
    for(int i=2;i<=H;i++){
        int A=bin(n,i-1),B=bin(n,i);
        for(int a=A-1;a>=0;a--)pre[a]=max(pre[a],pre[a+1]);
        vector<int> nex(B+1,NEG);
        int maxb=min(B,cap[i]-(n+1));
        for(int b=l0[i];b<=maxb;b++){
            int a=max(lo[i][b],(i*b+n-i)/(n-i+1));
            if(a>A||pre[a]==NEG)continue;
            nex[b]=pre[a]+den*min(b,l[i])-(lambda*(n-2*i)+mu)*b;
        }
        pre.swap(nex);
    }
    int v=*max_element(pre.begin(),pre.end());if(v==NEG)return INF;
    int bound=v+lambda*d+mu*t,total=0;for(int z:l)total+=z;
    if(bound<0)return INF;return total-bound/den;
}
void second(const Face& f){
    int r=accumulate(f.begin(),f.end(),0);invalid=false;
    Face l0=active_L(f,0);if(invalid||excess(l0)>0)return;++two_fit;
    if(shell_closes(f,r))return;++two_fail;
    Face best{};
    for(int k=1;k<n;k++){
        if(M[k]*r>I(N)*scale)break;
        Face l=active_L(f,k);if(invalid)return;int ex=excess(l);
        for(int lambda=0;lambda<=12;lambda++)for(int mu=0;mu<=16;mu++){
            ex=max(ex,joint(l,l0,lambda,mu,16));
            if(I(ex)*scale>=M[k]*r)return;
        }
        best[k]=ex;
    }
    ++final_fail;cout<<"residual "<<r;for(int i=0;i<=linkH;i++)cout<<' '<<f[i];
    for(int k=1;k<=3;k++)cout<<' '<<best[k];cout<<'\n';
}
}
#ifndef Q12_SHADOW_LIBRARY
int main(){
    using namespace newq12;n=12;m=n-1;N=1<<n;d=N/2-1;
    for(int i=0;i<=MAXN;i++)for(int j=0;j<=i;j++)C[i][j]=(j==0||j==i)?1:C[i-1][j-1]+C[i-1][j];
    edge_bounds();
    for(int i=1;i<=H;i++){lo[i].resize(bin(n,i)+1);for(int q=0;q<=bin(n,i);q++)lo[i][q]=kk(i,q,1);}
    capacities();constants();linkH=H-1;
    for(int k=0;k<=m;k++)for(int i=0;i<=m-k;i++){
        up[k][i].resize(bin(m,i)+1);for(int q=0;q<=bin(m,i);q++)up[k][i][q]=kk(m-i,q,k);
    }
    for(int a=0;a<=m;a++)for(int k=0;k<=a;k++)for(int i=1;i<=a-k;i++){
        active_up[a][k][i].resize(bin(a,i)+1);for(int q=0;q<=bin(a,i);q++)active_up[a][k][i][q]=kk(a-i,q,k);
    }
    Face f{};f[0]=1;enumerate_new(f,1,1);
    cout<<"all="<<all<<" active_fit="<<active_fit<<" active_fail="<<pending.size()<<'\n';
    for(int a=0;a<=m;a++)for(int i=2;i<=linkH;i++)if(maxq[a][i])Uniform(a,i,maxq[a][i],maxl[a][i]).run();
    use_two=true;for(const Face&f:pending)second(f);
    cout<<"two_fit="<<two_fit<<" two_fail="<<two_fail<<" final_fail="<<final_fail<<'\n';
    assert(all==251075&&active_fit==124574&&pending.size()==52620&&two_fit==10265&&two_fail==1106&&final_fail==153);
}
#endif
