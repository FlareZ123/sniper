// Exact mixed coefficients of homogeneous signed Ehrhart numerator samples.
// Each chamber supplied as positive integral multiples of rational ray generators.
#include <algorithm>
#include <array>
#include <cassert>
#include <cstdint>
#include <iostream>
#include <limits>
#include <string>
#include <vector>
#include <unordered_set>
#include <functional>
using I=__int128_t;
using V=std::vector<I>;
const int N=12;
I fact(int j){I p=1;for(int a=2;a<=j;++a)p*=a;return p;}
I power(I x,int e){I p=1;while(e--)p*=x;return p;}
std::string fmt(I x){if(x==0)return "0";bool neg=x<0;if(neg)x=-x;std::string s;while(x){s+=char('0'+x%10);x/=10;}if(neg)s+='-';std::reverse(s.begin(),s.end());return s;}
int n,D,S,C,R,J;
std::vector<V> w, coefficients;
std::vector<std::array<I,N>> coef;
std::vector<V> moment;
std::vector<std::vector<int>> simplices;
std::vector<std::vector<int>> membership;
std::vector<std::vector<int>> allowed;
std::vector<std::vector<int64_t>> rr;
std::vector<int64_t> hs;
std::vector<std::vector<int64_t>> qs;
std::vector<std::vector<std::array<I,N>>> stack;
std::array<int,N> path;
uint64_t total=0,bad=0,pure=0,allstrict=0;
I maxabs=0;
void visit(int depth,int from,const std::vector<int>& active){
    if(depth==D){
        ++total;bool positive=true;std::array<I,N> A{};
        for(int j=0;j<J;++j)for(int b=0;b<=D;++b)A[b]+=coef[j][b]*stack[depth][j][b];
        for(int s=0;s<S;++s){I value=0;for(int b=0;b<=D;++b)value+=moment[s][b]*A[b];
            if(value<0){if(bad<12){std::cerr<<"negative chamber "<<C<<" sample "<<s<<" val="<<fmt(value)<<" rays";for(int i=0;i<D;++i)std::cerr<<" "<<path[i];std::cerr<<"\n";}++bad;positive=false;}
            if(value==0)positive=false;
        }
        if(path[0]==path[D-1] && hs[path[0]]>0){++pure;if(!positive){++bad;std::cerr<<"nonpositive pure ray chamber "<<C<<" ray "<<path[0]<<"\n";}}
        return;
    }
    // Union of ray indices in all simplices containing the current support.
    std::vector<int> cand;std::vector<char> mark(R,0);for(int f:active)for(int r:simplices[f])if(r>=from&&!mark[r]){mark[r]=1;cand.push_back(r);}std::sort(cand.begin(),cand.end());
    for(int r:cand){
        path[depth]=r;I h=hs[r];
        for(int j=0;j<J;++j){I q=qs[j][r];auto& u=stack[depth][j];auto& v=stack[depth+1][j];v[0]=h*u[0];for(int b=1;b<=depth;++b)v[b]=q*u[b-1]+h*u[b];v[depth+1]=q*u[depth];}
        if(depth>0&&path[depth-1]==r)visit(depth+1,r,active);
        else if(depth+1==D)visit(depth+1,r,active);
        else {std::vector<int> next;std::set_intersection(active.begin(),active.end(),membership[r].begin(),membership[r].end(),std::back_inserter(next));assert(!next.empty());visit(depth+1,r,next);}
    }
}

int main(){
    int nch,unit;std::cin>>n>>nch>>S>>unit;D=n-1;assert(n>=3&&n<=7&&S>0&&(unit==0||unit==1));
    w.assign(S,V(D+1));for(int s=0;s<S;++s)for(int m=0;m<=D;++m){int64_t a;std::cin>>a;w[s][m]=a;}
    moment.assign(S,V(D+1));for(int s=0;s<S;++s)for(int b=0;b<=D;++b)for(int m=0;m<=D;++m)moment[s][b]+=w[s][m]*power(m,b);
    for(C=0;C<nch;++C){
        int nt;std::cin>>R>>J>>nt;assert(R>0&&J>0&&nt>0);rr.assign(R,std::vector<int64_t>(n+2));hs.resize(R);int64_t maxr=0;
        for(int r=0;r<R;++r){for(auto& x:rr[r]){std::cin>>x;assert(x>=0);maxr=std::max(maxr,x);}hs[r]=rr[r].back();}
        qs.assign(J,std::vector<int64_t>(R));coef.assign(J,std::array<I,N>{});
        I maxco=0;
        for(int j=0;j<J;++j){int sz;std::cin>>sz;assert(sz<=D);std::vector<int> sub(sz);for(int& x:sub){std::cin>>x;assert(0<=x&&x<n);}
            for(int r=0;r<R;++r){int64_t q=rr[r][0];for(int i:sub)q-=rr[r][i+1];assert(q>=0);qs[j][r]=q;}
            V e(D+1);e[0]=1;for(int i=1;i<=D;++i){for(int b=i;b>=1;--b)e[b]=e[b]*(i-sz)+e[b-1];e[0]*=i-sz;}
            for(int b=0;b<=D;++b){I a=e[b]*fact(b)*fact(D-b)*(sz%2?-1:1);coef[j][b]=a;maxco=std::max(maxco,a<0?-a:a);}
        }
        // Bound every intermediate absolute value: coefficient in product of
        // D nonnegative linear forms at most (2 maxr)^D, and dot product
        // <= J(D+1) maxco (2 maxr)^D. Check in unsigned arithmetic first.
        __uint128_t lim=(__uint128_t(1)<<126), bound=J*(D+1);
        auto mul=[&](I x){assert(x>=0);if(x && bound>lim/(__uint128_t)x){std::cerr<<"range overflow\n";exit(2);}bound*=x;};
        mul(std::max<I>(1,maxco));for(int i=0;i<D;++i)mul(2*I(maxr));I maxmoment=0;for(auto&v:moment)for(I x:v)maxmoment=std::max(maxmoment,x<0?-x:x);mul(std::max<I>(1,maxmoment));mul(D+1);
        simplices.assign(nt,std::vector<int>(n+2-unit));membership.assign(R,{});for(int f=0;f<nt;++f)for(int&r:simplices[f]){std::cin>>r;assert(0<=r&&r<R);membership[r].push_back(f);}for(int r=0;r<R;++r)assert(!membership[r].empty());
        std::vector<int> active(nt);for(int i=0;i<nt;++i)active[i]=i;
        stack.assign(D+1,std::vector<std::array<I,N>>(J));for(int j=0;j<J;++j)stack[0][j][0]=1;
        visit(0,0,active);
        if(C%20==0 || C+1==nch)std::cout<<"ch "<<C+1<<" / "<<nch<<" total "<<total<<" pure "<<pure<<" bad "<<bad<<std::endl;
    }
    std::cout<<"RESULT n="<<n<<" chambers="<<nch<<" mixed="<<total<<" positive_pure="<<pure<<" bad="<<bad<<std::endl;
    return bad?1:0;
}
