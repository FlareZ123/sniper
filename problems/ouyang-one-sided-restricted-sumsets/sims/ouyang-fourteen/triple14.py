from pathlib import Path
s=Path('wide14b.cpp').read_text()
s=s.replace('int anchorCount=0,anchorRows[3],anchorUsed=0;','int anchorCount=0,anchorRows[3],anchorUsed=0;int xlower[MAXP],xupper[MAXP];')
s=s.replace('nXnodes++;if(!q){','''nXnodes++;if((nXnodes&((1<<20)-1))==0){static auto last=chrono::steady_clock::now();auto now=chrono::steady_clock::now();if(chrono::duration_cast<chrono::seconds>(now-last).count()>=10){cerr<<"XPROGRESS p="<<p<<" m="<<cur.m<<" r="<<cur.r<<" Xnodes="<<nXnodes<<" shapes="<<nCanon<<" searches="<<nSearch<<" anchors="<<nAnchors<<'\\n';last=now;}}if(!q){''')
s=s.replace('if(corr[d]<cur.x-N+2)return;','if(corr[d]<xlower[d]||corr[d]>xupper[d])return;')
s=s.replace('if(corr[d]+2*q<cur.x-N+2||pop(poss&rot(poss,d))<cur.x-N+2)', 'if(corr[d]>xupper[d]||corr[d]+2*q<xlower[d]||pop(poss&rot(poss,d))<xlower[d])')
s=s.replace('int K=b2(q.x)-q.r*(q.x-N+2);chosen=seedset;', 'int K=b2(q.x);for(int d:ds)K-=xlower[d];chosen=seedset;')
# Export transfer bounds; recompute before each residual shape/case search.
s=s.replace('if(matchingBound(r,ua,ux)>ka+kx-suma-sumx)return false;\n return true;', 'if(matchingBound(r,ua,ux)>ka+kx-suma-sumx)return false;\n for(int i=0;i<r;i++){xlower[gd[i]]=LX+ux[i];xupper[gd[i]]=LX+vx[i];}\n return true;')
s=s.replace('for(auto q:v){if(!spectral(*q,lam2,lam))continue;', 'for(auto q:v){if(!spectral(*q,lam2,lam))continue;assert(transfer(*q));')
# Third anchor extension.
a='''anchorCount=2;anchorRows[0]=0;anchorRows[1]=a;anchorUsed=used0|(omit>=0?1<<omit:0);nAnchors++;
   fixedsearch(B,z,forbidden,q,lowE);'''
b=r'''anchorCount=2;anchorRows[0]=0;anchorRows[1]=a;anchorUsed=used0|(omit>=0?1<<omit:0);nAnchors++;
   if(p>61||q.x-pop(z)<=6){fixedsearch(B,z,forbidden,q,lowE);continue;}
   // If p is dense and more than six points remain, force a third low-deficit row.
   int used1=anchorUsed,hh=e0?q.m-1:q.m-(N-pop(U(used1)))/2-1;assert(hh>=2&&hh<q.m);
   vector<int> ss;for(int a2=1;a2<p;a2++)if(a2!=a)ss.push_back(a2);
   sort(ss.begin(),ss.end(),[&](int a2,int b2){int x=pop(rows[a2]&z),y=pop(rows[b2]&z);return x!=y?x>y:a2<b2;});
   for(int pos2=hh-2;pos2<(int)ss.size();pos2++){int a2=ss[pos2];S row2=rows[a2];if(pop(row2&forbidden)>1)continue;
    for(int omit2=-1;omit2<N;omit2++){if(e0&&omit2<0)continue;if(omit2>=0&&(used1>>omit2&1))continue;
     S bad2;if(omit2>=0)bad2.set((a2+BL[omit2])%p);S good2=row2^bad2;if((bad2&z).any()||(good2&forbidden).any())continue;
     S zz=z|good2,ff=forbidden|bad2;if(pop(zz)>q.x)continue;
     anchorCount=3;anchorRows[2]=a2;anchorUsed=used1|(omit2>=0?1<<omit2:0);nAnchors++;
     fixedsearch(B,zz,ff,q,lowE);
    }
   }
   anchorCount=2;anchorUsed=used1;'''
assert a in s;s=s.replace(a,b)
Path('wide14c.cpp').write_text(s)
