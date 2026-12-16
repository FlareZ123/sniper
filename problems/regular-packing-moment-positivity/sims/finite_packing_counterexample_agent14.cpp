// Exact raw moment counterexample for pi_16 (length 22), overlap 3.
// Build: g++ -O3 -std=c++17 finite_packing_counterexample_agent14.cpp -lgmpxx -lgmp -o finite_counterexample
// Run: ./finite_counterexample ; all operations are exact integer arithmetic.
#include <gmpxx.h>
#include <vector>
#include <iostream>
#include <fstream>
#include <cassert>
#include <algorithm>
using namespace std;
using Z=mpz_class;
// s,t are cumulative gaps S2,S1, initially (1,2). All states have t>s.
vector<Z> moments(int H,int N){
    int L=2*N+5;
    vector<vector<Z>> D(N+2,vector<Z>(L)), E=D, A=D;
    D[1][2]=1; vector<Z> M{1};
    for(int r=1;r<=N;r++){
        int last=2*r;
        // H+1 suffix sums give binom(H+t-u,t-u), for t>=u.
        for(int s=1;s<=r;s++){
            for(int u=s;u<=last;u++)A[s][u]=D[s][u];
            for(int k=0;k<=H;k++)for(int u=last-1;u>=s;u--)A[s][u]+=A[s][u+1];
        }
        Z total=0;
        // U1=u, U2=v. New S1=u+2,S2=v+1; v<=s<=u.
        for(int u=1;u<=last;u++){
            Z z=0;
            for(int v=min(u,r);v>=1;v--){z+=A[v][u];E[v+1][u+2]=z;total+=z;}
            E[1][u+2]=z;total+=z;
        }
        D.swap(E); D[1][2]=0; // sole initial state, never re-created
        M.push_back(total);
        if(N>100 && r%100==0)cout<<"raw moments through "<<r<<endl;
    }
    return M;
}
// Independent ideal-count DP on counts of the three named chains.
Z direct(int H,int r){
    int j=r+1,na=j*(H+1)+1,nb=j+1;
    vector<vector<vector<Z>>> D(na+1,vector<vector<Z>>(nb+1,vector<Z>(nb+1)));
    D[0][0][0]=1;
    for(int a=0;a<=na;a++)for(int b=0;b<=nb;b++)for(int c=0;c<=nb;c++){
        if(a<na)D[a+1][b][c]+=D[a][b][c];
        if(b<nb && a>=min(b+1,j)*(H+1)+1)D[a][b+1][c]+=D[a][b][c];
        if(c<nb && b>=min(c+2,nb))D[a][b][c+1]+=D[a][b][c];
    }
    return D[na][nb][nb];
}
// P(x)=sum C[k] T_k(2x/A-1). A is simply a rational basis scale.
const long C[]={
5000436167L,10000000000L,9997383172L,9993023238L,9986921930L,9979082191L,9969507312L,9958201779L,
9945170438L,9930419306L,9913954772L,9895784364L,9875916002L,9854358708L,9831121909L,9806216099L,
9779652193L,9751442124L,9721598269L,9690133975L,9657063045L,9622400207L,9586160658L,9548360468L,
9509016191L,9468145199L,9425765358L,9381895304L,9336554170L,9289761807L,9241538564L,9191905467L,
9140884024L,9088496384L,9034765163L,8979713579L,8923365296L,8865744548L,8806875985L,8746784801L,
8685496569L,8623037384L,8559433676L,8494712380L,8428900715L,8362026395L,8294117359L,8225202036L,
8155309013L,8084467368L,8012706266L,7940055365L,7866544339L,7792203354L,7717062521L,7641152445L,
7564503599L,7487146958L,7409113285L,7330433849L,7251139634L,7171262129L,7090832467L,7009882283L,
6928442787L,6846545687L,6764222202L,6681504036L,6598422349L,6515008765L,6431294319L,6347310482L,
6263088095L,6178658405L,6094051995L,6009299813L,5924432120L,5839479497L,5754471821L,5669439233L,
5584411168L,5499417261L,5414486446L,5329647786L,5244929654L,5160360482L,5075968026L,4991780027L,
4907823571L,4824125649L,4740712627L,4657610692L,4574845438L,4492442201L,4410425754L,4328820535L,
4247650450L,4166938996L,4086709167L,4006983482L,3927783982L,3849132170L,3771049096L,3693555216L,
3616670551L,3540414486L,3464805977L,3389863312L,3315604351L,3242046271L,3169205805L,3097098998L,
3025741436L,2955148021L,2885333166L,2816310622L,2748093614L,2680694733L,2614126002L,2548398851L,
2483524088L,2419511986L,2356372129L,2294113635L,2232744864L,2172273783L,2112707530L,2054052931L,
1996315906L,1939502151L,1883616378L,1828663165L,1774646033L,1721568453L,1669432775L,1618241383L,
1567995475L,1518696364L,1470344128L,1422939029L,1376480050L,1330966429L,1286396089L,1242767261L,
1200076852L,1158322111L,1117498965L,1077603711L,1038631340L,1000577225L,963435467L,927200546L,
891865720L,857424609L,823869679L,791193723L,759388467L,728445912L,698357097L,669113272L,
640704838L,613122335L,586355580L,560394447L,535228221L,510846153L,487237050L,464389588L,
442292144L,420932872L,400299768L,380380514L,361162775L,342633813L,324781012L,307591269L,
291051726L,275148978L,259869970L,245201047L,231129001L,217639989L,204720686L,192357121L,
180535890L,169242955L,158464871L,148187588L,138397655L,129081073L,120224417L,111813794L,
103835837L,96276817L,89123459L,82362247L,75980028L,69963555L,64299823L,58975903L,
53978970L,49296455L,44915743L,40824666L,37010851L,33462564L,30167706L,27115010L,
24292680L,21689943L,19295337L,17098608L,15088658L,13255768L,11589239L,10079896L,
8717473L,7493350L,6397724L,5422530L,4558465L,3798018L,3132418L,2554702L,
2056663L,1631879L,1272737L,973345L,726716L,527472L,369281L,247260L,
155762L,90371L,46147L,19093L,4960L,
};
int main(int argc,char**argv){
    for(int H=0;H<=4;H++){auto M=moments(H,5);for(int r=0;r<=5;r++)assert(M[r]==direct(H,r));}
    auto test=moments(16,5);for(int r=0;r<=5;r++)assert(test[r]==direct(16,r));
    constexpr int H=16,A=2392,d=sizeof(C)/sizeof(C[0])-1;
    static_assert(d==236);
    vector<Z> M;
    if(argc==1)M=moments(H,2*d);
    else{ifstream in(argv[1]);Z z;while(M.size()<=2*d && in>>z)M.push_back(z);assert(M.size()==2*d+1);}
    assert(M.size()==2*d+1);
    assert(M[0]==1 && M[1]==36 && M[2]==9525 && M[3]==5130138 && M[4]==Z("3945233664"));
    vector<Z> ap(d+1);ap[0]=1;for(int k=1;k<=d;k++)ap[k]=ap[k-1]*A;
    // q=A^k T_k(2x/A-1), p is previous polynomial. R=A^d P.
    vector<Z> R(d+1),p{1},q{-A,2};
    R[0]=ap[d]*C[0];
    for(int k=1;k<=d;k++){
        if(k>=2){vector<Z> t(k+1);for(int i=0;i<k;i++){t[i]-=2*A*q[i];t[i+1]+=4*q[i];}for(int i=0;i<k-1;i++)t[i]-=A*A*p[i];p.swap(q);q.swap(t);}
        Z f=ap[d-k]*C[k];for(int i=0;i<=k;i++)R[i]+=f*q[i];
    }
    vector<Z> S(2*d+1);for(int i=0;i<=d;i++)for(int j=0;j<=d;j++)S[i+j]+=R[i]*R[j];
    Z num=0,den=ap[d]*ap[d];for(int k=0;k<=2*d;k++)num+=S[k]*M[k];
    assert(-4875*den<num && num<-4874*den);
    cout<<"PASS 36 independent direct counts; H=16, degree=236, raw moments through 472; -4875 < L(P^2) < -4874."<<endl;
}
