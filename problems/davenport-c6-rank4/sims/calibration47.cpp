// Build beside ternary_inverse47.cpp; tests a nontrivial known symmetric pullback.
#define main census_main47
#include "ternary_inverse47.cpp"
#undef main
int main(){for(int i=1;i<p;i++){for(int j=1;j<p;j++)if(i*j%p==1)inv[i]=j;assert(inv[i]);}
 Mat m={2,1,0,1,2,1,0,1,2}, n={1,1,0,0,2,1,0,0,2};
 assert(det(m)&&det(n));Mat mi=inverse(m,det(m));
 for(int j=0;j<3;j++){V e{};e[j]=1;assert(mv(mi,mv(m,e))==e);assert(mv(m,mv(mi,e))==e);}
 F27 t{};for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int k=0;k<3;k++)t[9*i+3*j+k]=md(1+i+j+k+2*(i*j+j*k+k*i)+3*i*j*k);
 F27 f{};for(int i=0;i<3;i++)for(int j=0;j<3;j++)for(int k=0;k<3;k++){V x{},y{},z{};x[i]=y[j]=z[k]=1;f[9*i+3*j+k]=F(t,x,mv(m,y),mv(n,z));}
 auto g=symmetrizer(f);bool found=false;g.projective([&](const Mat&mm){for(int s=1;s<p;s++){Mat a=mm;for(int&v:a)v=v*s%p;if(a==m)found=true;}});assert(found);
 auto rels=make_rels();const Rel&a=rels[rels.size()/3];const Rel&b=rels[rels.size()/2];const Rel&c=rels[rels.size()*2/3];
 for(int d=1;d<4;d++)for(int cos=0;cos<2;cos++)for(int k=0;k<4;k++){
  int i=pairidx(d,cos),j=pairidx(d,1^cos^ell(d,k));int rhs=md(F(t,a.phys[i],a.phys[i^d],mv(n,c.phys[k]))+F(t,mv(m,b.phys[j]),mv(m,b.phys[j^d]),mv(n,c.phys[k^d])));
  for(int s=1;s<p;s++){Mat m0=m;for(int&x:m0)x=x*inv[s]%p;Mat i0=inverse(m0,det(m0));int u=F(f,a.phys[i],mv(i0,a.phys[i^d]),c.phys[k]);int v=F(f,mv(m0,b.phys[j]),b.phys[j^d],c.phys[k^d]);assert(md(u+s*s*v-s*rhs)==0);}
 }
 cout<<"Known symmetric pullback: PASS p="<<p<<endl;
}
