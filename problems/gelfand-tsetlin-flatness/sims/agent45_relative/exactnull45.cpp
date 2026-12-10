// Literal exhaustive evaluation of the candidate relative relation on S_n/S_(n-2).
#define main relative_main
#include "relative45.cpp"
#undef main
void rightT(int n,int i,int j,const F*a,F*b){int m=fact[n-1];
    #pragma omp parallel for schedule(static)
    for(int k=0;k<n;k++){auto[kp,u,v]=splitT(n,i,j,k);F* dest=b+size_t(k)*m;fill(dest,dest+m,F{});addT(n-1,u,v,a+size_t(kp)*m,dest);}}
void applypoly(int n,int j,const vector<int>&p,vector<F>&v){int N=fact[n];vector<F>a(N),b(N);for(int i=0;i<N;i++)a[i]=p.back()==1?v[i]:p.back()==2?neg(v[i]):F{};for(int k=int(p.size())-2;k>=0;k--){mult(n,j,a.data(),b.data());if(p[k]==1)addcopy(v.data(),b.data(),N);if(p[k]==2)subcopy(v.data(),b.data(),N);a.swap(b);}v.swap(a);}
int main(int argc,char**argv){assert(argc==1||argc==2);prepare();int n=10,N=fact[n];vector<F>d(1,F{1,0});string w="0120120102";for(int j=2;j<=n;j++){vector<F>v(fact[j]);copy(d.begin(),d.end(),v.begin()+size_t(j-1)*fact[j-1]);CRT crt(j);int r=w[j-1]-'0',a=j==7;applypoly(j,j,crt.coeff[r][a],v);d.swap(v);}assert(any_of(d.begin(),d.end(),[](F x){return x.u&1||x.v&1;}));vector<F>buf(N);mult(n,n,d.data(),buf.data());for(int i=0;i<N;i++){int a=digit(d[i],0),b=mod3(digit(buf[i],0)-2*a);if(b==1)d[i].u|=2;if(b==2)d[i].v|=2;}cout<<"LEFT d0=e_w J7; d1=d0*(J10-2) literal PASS"<<endl;
    if(argc==2){int D0=8370,D1=8422;ifstream f(argv[1],ios::binary);assert(f);for(int k=0;k<2;k++){int id=k?D1:D0,lane=id%64;f.seekg(size_t(id/64)*N*sizeof(F));f.read((char*)buf.data(),size_t(N)*sizeof(F));assert(f);for(int i=0;i<N;i++)assert(digit(d[i],k)==digit(buf[i],lane));}cout<<"direct product matches planned basis vectors PASS"<<endl;}
    vector<F>A(N),B(N),base(N),tmp(N),sum(N),aux(N);int checked=0,used=0;vector<pair<int,int>> labels;CRT c10(10),c9(9);auto flush=[&](){if(!used)return;mult(n,n,A.data(),sum.data());mult(n,n-1,A.data(),aux.data());addcopy(aux.data(),sum.data(),N);subcopy(A.data(),sum.data(),N);addcopy(B.data(),sum.data(),N);applypoly(n,n,c10.coeff[0][0],sum);applypoly(n,n-1,c9.coeff[1][0],sum);W nonzero=0;for(auto x:sum)nonzero|=x.u|x.v;W valid=used==64?~W(0):(W(1)<<used)-1;nonzero&=valid;cout<<"COSET batch "<<used<<" nonzero mask="<<hex<<nonzero<<dec<<endl;for(int k=0;k<used;k++)if(nonzero>>k&1)cout<<"NONZERO "<<labels[k].first<<" "<<labels[k].second<<endl;assert(!nonzero);checked+=used;used=0;labels.clear();fill(A.begin(),A.end(),F{});fill(B.begin(),B.end(),F{});};
    for(int b=0;b<n;b++){rightT(n,b,n-1,d.data(),base.data());for(int a=0;a<n-1;a++){rightT(n,a,n-2,base.data(),tmp.data());W bit=W(1)<<used;
        #pragma omp parallel for schedule(static)
        for(int i=0;i<N;i++){if(tmp[i].u&1)A[i].u|=bit;if(tmp[i].v&1)A[i].v|=bit;if(tmp[i].u&2)B[i].u|=bit;if(tmp[i].v&2)B[i].v|=bit;}labels.emplace_back(a,b);used++;if(used==64)flush();}}
    flush();assert(checked==n*(n-1));cout<<"EXACT ZERO on "<<checked<<" right S8-coset representatives"<<endl;
}
