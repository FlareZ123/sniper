#define main oldmain
#include "ternary5_field11.cpp"
#undef main
Poly mm(Poly x,Poly y,Poly f){return rem(mul(x,y),f);}
Poly inverse(Poly x,Poly f){Poly r=f,s=x,t{},u{1,0};while(!zero(s)){Poly q{};Poly z=r;int ds=deg(s);while(deg(z)>=ds){int dz=deg(z);bool one=((z.a>>dz)&1)==((s.a>>ds)&1);Poly c=one?Poly{1,0}:Poly{0,1};q=q+shift(c,dz-ds);z=z+shift(one?neg(s):s,dz-ds);}Poly v=t+neg(mm(q,u,f));r=s;s=z;t=u;u=v;}assert(deg(r)==0);return r.a?t:neg(t);}
int quotient(Poly x){x.a>>=4;x.b>>=4;return encode(norm(x));}
int main(int argc,char**argv){assert(argc==2);power3[0]=1;for(int i=1;i<14;i++)power3[i]=3*power3[i-1];for(int i=1;i<(1<<13);i++)powsum[i]=powsum[i&(i-1)]+power3[__builtin_ctz(i)];
 vector<Poly> primes,mods;for(int d=1;d<=5;d++)for(int x=power3[d];x<2*power3[d];x++){Poly p=decode(x);bool ok=true;for(Poly f:primes){if(2*deg(f)>d)break;if(zero(rem(p,f))){ok=false;break;}}if(ok)primes.push_back(p);}assert(primes.size()==80);for(int x=power3[11];x<2*power3[11];x++){Poly p=decode(x);bool ok=true;for(Poly f:primes)if(zero(rem(p,f))){ok=false;break;}if(ok)mods.push_back(p);}assert(mods.size()==16104);
 vector<vector<int>>bases;ifstream in(argv[1]);vector<int> b0(5);while(in>>b0[0]>>b0[1]>>b0[2]>>b0[3]>>b0[4])bases.push_back(b0);assert(bases.size()==96);
 auto A=points({1,3,9,27});vector<int>seen(power3[11],-1);int stamp=0;long long tests=0,compatible=0,ratioCalls=0;int maxR=0;
 for(auto bs:bases){auto B=points(bs);vector<Poly>prod;for(Poly a:A)for(Poly b:B)prod.push_back(mul(a,b));assert(prod.size()==4840);sort(prod.begin(),prod.end(),[](Poly x,Poly y){if(deg(x)!=deg(y))return deg(x)>deg(y);return encode(x)<encode(y);});
  for(Poly f:mods){stamp++;tests++;bool ok=true;for(Poly p:prod){Poly r=norm(rem(p,f));if(zero(r)||seen[encode(r)]==stamp){ok=false;break;}seen[encode(r)]=stamp;}if(!ok)continue;compatible++;
   bool mark[2187]={};int left=1093,rc=0;
   for(int i=0;i<121&&left;i++){Poly inv=inverse(B[i],f);assert(encode(mm(inv,B[i],f))==1);for(int j=0;j<121&&left;j++)if(j!=i){rc++;Poly r=mm(B[j],inv,f);for(Poly a:A){int z=quotient(mm(r,a,f));assert(z);if(!mark[z]){mark[z]=1;left--;}}}}
   ratioCalls+=rc;maxR=max(maxR,rc);
   if(left){for(int d=0;d<7;d++)for(int z=power3[d];z<2*power3[d];z++)if(!mark[z]){int v=z*power3[4];auto AA=points({1,3,9,27,v});vector<int>used;for(Poly a:AA)for(Poly b:B)used.push_back(encode(norm(mm(a,b,f))));sort(used.begin(),used.end());assert(used.front()>0&&adjacent_find(used.begin(),used.end())==used.end());cout<<"FOUND modulus "<<encode(f)<<" A extension "<<v<<" B ";for(int b:bs)cout<<b<<" ";cout<<"\n";return 0;}}
  }
  if(tests%(16104*12)==0)cerr<<"done "<<tests<<" compatible "<<compatible<<" ratio calls "<<ratioCalls<<" max "<<maxR<<"\n";
 }
 cout<<"NO extension of P3 with any of the 96 optimal B spaces, tests="<<tests<<" compatible="<<compatible<<" ratios="<<ratioCalls<<" max="<<maxR<<"\n";
}
